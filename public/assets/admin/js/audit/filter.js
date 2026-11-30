import { formatDateTime } from '../helper.js';

const form = document.querySelector('#form');
const tableBody = document.querySelector('#table-body');
const searchBtn = form.querySelector('#search-btn');

const columns = [
    'action',
    'description',
    'entity_type',
    'actor_username',
    'created_at'
];

function showTableMessage(message) {
    tableBody.replaceChildren();

    const cell = tableBody.insertRow().insertCell();
    cell.colSpan = columns.length;
    cell.textContent = message;
}

async function loadAuditLogs() {
    const filters = new URLSearchParams(new FormData(form));

    searchBtn.disabled = true;
    showTableMessage('Loading audit logs...');

    try {
        const response = await fetch(`/api/audit/filter?${filters}`);

        const { result, data } = await response.json();

        if (!result.success) {
            showTableMessage(result.message);
            return;
        }

        if (data.length === 0) {
            showTableMessage('No audit logs match your filters.');
            return;
        }

        tableBody.replaceChildren();

        for (const log of data) {
            const row = tableBody.insertRow();

            for (const column of columns) {
                const cell = row.insertCell();
                const value = log[column];

                cell.textContent = column === 'created_at' ? formatDateTime(value) : (value ?? '-');
            }
        }
    } catch {
        showTableMessage('Unable to load audit logs. Please try again.');
    } finally {
        searchBtn.disabled = false;
    }
}

form.addEventListener('submit', (event) => {
    event.preventDefault();
    loadAuditLogs();
});

loadAuditLogs();
