import { api, showChoice } from "../../../helper.js";

const form = document.getElementById('form');

async function loadFilterOptions() {
    let retry = false;

    try {
        const response = await api('/api/audit/filter-options');
        const { result, data } = await response.json();

        if (!response.ok || !result.success) return;

        const actionSelect = document.getElementById('action');

        for (const action of data.actions) {
            actionSelect.add(new Option(action, action.toLowerCase()));
        }

        form.elements.namedItem('from').value = data.defaults.from;
        form.elements.namedItem('to').value = data.defaults.to;
    } catch {
        retry = await showChoice(
            'Something Went Wrong',
            'Unable to load audit actions. Would you like to try again?',
            'Retry',
            'Cancel'
        );
    }

    if (retry) {
        await loadFilterOptions();
    }
}

await loadFilterOptions();

function tableMessage(message) {
    const tableBody = document.getElementById('table-body');
    tableBody.replaceChildren();

    const cell = tableBody.insertRow().insertCell();
    cell.colSpan = 5;
    cell.textContent = message;
}

function renderEntries(entries) {
    if (entries.length === 0) {
        tableMessage('No audit logs match your filters.');
        return;
    }

    const tableBody = document.getElementById('table-body');
    const actionTemplate = document.getElementById('entry-actions-template');
    const columns = ['action', 'description', 'actor_username', 'created_at'];

    tableBody.replaceChildren();

    for (const entry of entries) {
        const row = tableBody.insertRow();
        row.dataset.id = String(entry.id);

        for (const column of columns) {
            const value = entry[column];
            const cell = row.insertCell();

            cell.textContent = value ?? '-';
        }

        row.insertCell().append(template.content.cloneNode(true));
    }
}

const searchButton = document.getElementById('search-btn');

async function loadEntries(updateUrl = false) {
    const params = new URLSearchParams(new FormData(form));
    params.set('page', '1');

    searchButton.disabled = true;
    tableMessage('Loading audit logs...');

    const entriesCount = document.getElementById('entries-count');
    entriesCount.textContent = '- entries';

    try {
        const response = await api(`/api/audit/entries?${params}`);
    }
}
