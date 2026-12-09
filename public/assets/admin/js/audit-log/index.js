import { api, showChoice, showPageNumber } from "../../../helper.js";

const form = document.getElementById('form');

async function loadFilterOptions() {
    let retry = false;

    try {
        const response = await api('/api/audit/filter-options');
        const { result, data } = await response.json();

        if (!response.ok || !result.success) return;

        const actionSelect = document.getElementById('action');

        for (const action of data.actions) {
            actionSelect.add(new Option(action, action));
        }

        const { start_date, end_date} = data.defaults;

        const startDateInput = form.elements.namedItem('start_date');
        startDateInput.min = start_date;
        startDateInput.max = end_date;
        startDateInput.value = start_date;

        const endDateInput = form.elements.namedItem('end_date');
        endDateInput.min = start_date;
        endDateInput.max = end_date;
        endDateInput.value = end_date;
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

function showNewEntries(count) {
    const notice = document.getElementById('new-entries-notice');
    notice.hidden = count <= 0;

    if (count <= 0) return;

    const link = document.getElementById('new-entries-link');
    const label = count === 1 ? 'entry' : 'entries';
    link.textContent = `${count} new ${label} added. View latest.`;
}

const userId = document.getElementById('user-id').value;
const totalEntriesKey = `${userId}:audit:total-entries`;

let displayedTotalEntries = null;
let latestTotalEntries = 0;
let checkingTotalEntries = false;

function updateTotalEntries(total, share = false) {
    if (!Number.isSafeInteger(total) || total < 0) return;

    latestTotalEntries = Math.max(latestTotalEntries, total);

    if (displayedTotalEntries !== null) {
        showNewEntries(latestTotalEntries - displayedTotalEntries);
    }

    if (share) {
        try {
            localStorage.setItem(totalEntriesKey, JSON.stringify(latestTotalEntries));
        } catch (error) {
            console.warn('Unable to save entry count to localStorage.', error);
        }
    }
}

window.addEventListener('storage', (event) => {
    if (event.key === totalEntriesKey && event.newValue !== null) {
        updateTotalEntries(Number(event.newValue));
    }
});

async function checkForNewEntries() {
    if (document.hidden || displayedTotalEntries === null || checkingTotalEntries) return;

    checkingTotalEntries = true;

    try {
        const response = await fetch('/api/audit/count', { cache: 'no-store' });

        const { result, data } = await response.json();

        if (!response.ok || !result.success) return;

        updateTotalEntries(data.total_entries, true);
    } catch (error) {
        console.warn('Unable to check for new entries.', error);
    } finally {
        checkingTotalEntries = false;
    }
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

        row.insertCell().append(actionTemplate.content.cloneNode(true));
    }
}

function renderPagination({ min_page, max_page, current_page }) {
    const previousButton = document.getElementById('previous-btn');
    previousButton.disabled = current_page <= min_page;

    const nextButton = document.getElementById('next-btn');
    nextButton.disabled = current_page >= max_page;

    const pageInfo = document.getElementById('page-info');
    pageInfo.textContent = `Page ${current_page} of ${max_page}`;
    pageInfo.disabled = false;

    const pageNumbers = document.getElementById('page-numbers');
    pageNumbers.replaceChildren();

    const pages = new Set([min_page]);
    const start = Math.max(min_page, current_page - 2);
    const end = Math.min(max_page, current_page + 2);

    for (let page = start; page <= end; page += 1) {
        pages.add(page);
    }

    pages.add(max_page);

    let previousPage = min_page;

    for (const page of pages) {
        if (page - previousPage > 1) {
            const ellipsis = document.createElement('button');
            ellipsis.type = 'button';
            ellipsis.textContent = '...';
            ellipsis.dataset.pagePrompt = '';
            pageNumbers.append(ellipsis);
        }

        const button = document.createElement('button');
        button.type = 'button';
        button.dataset.page = String(page);
        button.textContent = String(page);
        button.disabled = page === current_page;

        pageNumbers.append(button);
        previousPage = page;
    }
}

let appliedFilters;
let pagination;
let entriesRequest;

async function loadEntries(page = 1) {
    entriesRequest?.abort();
    detailsRequest?.abort();

    const request = new AbortController();
    entriesRequest = request;

    const params = new URLSearchParams(appliedFilters);
    params.set('page', String(page));

    tableMessage('Loading audit logs...');

    const entriesCount = document.getElementById('entries-count');
    entriesCount.textContent = '- entries';

    let retry = false;

    try {
        const response = await api(`/api/audit/entries?${params}`, { signal: request.signal });

        const { result, data, total_items, total_entries, min_page, max_page, current_page } = await response.json();

        if (request.signal.aborted) return;

        if (!response.ok || !result.success) {
            tableMessage('Unable to load audit logs. Please try again.');
            return;
        }

        renderEntries(data);

        const label = total_items === 1 ? 'entry' : 'entries';
        entriesCount.textContent = `${total_items.toLocaleString()} ${label}`;

        pagination = { min_page, max_page, current_page };
        renderPagination(pagination);

        displayedTotalEntries = total_entries;
        updateTotalEntries(total_entries, true);

        params.set('page', String(current_page));

        const url = new URL(window.location.href);
        url.search = params.toString();
        history.replaceState(history.state, '', url);
    } catch {
        if (request.signal.aborted) return;

        tableMessage('Unable to load audit logs. Please try again.');

        retry = await showChoice(
            'Something Went Wrong',
            'Unable to load audit logs. Would you like to try again?',
            'Retry',
            'Cancel'
        );

        if (!retry) return;
    } finally {
        if (entriesRequest === request) {
            entriesRequest = undefined;
        }
    }

    if (request.signal.aborted) return;

    if (retry) {
        await loadEntries(page);
        return;
    }
}

let detailsRequest;

async function details(id, button) {
    detailsRequest?.abort();

    const request = new AbortController();
    detailsRequest = request;

    button.disabled = true;

    let retry = false;

    try {
        const params = new URLSearchParams({ id });
        const response = await api(`/api/audit/entry?${params}`, { signal: request.signal });

        const { result, data } = await response.json();

        if (request.signal.aborted || !response.ok || !result.success) return;

        const fields = [
            ['ID', data.id],
            ['Action', data.action],
            ['Description', data.description],
            ['Actor', data.actor_username],
            ['Actor ID', data.actor_id],
            ['Entity Type', data.entity_type],
            ['Entity ID', data.entity_id],
            ['Timestamp', data.created_at]
        ];

        const details = document.getElementById('details');
        details.replaceChildren();

        for (const [name, value] of fields) {
            const term = document.createElement('dt');
            term.textContent = name;

            const description = document.createElement('dd');
            description.textContent = value ?? '-';

            details.append(term, description);
        }
    } catch {
        if (request.signal.aborted) return;

        retry = await showChoice(
            'Something Went Wrong',
            'Unable to load details. Would you like to try again?',
            'Retry',
            'Cancel'
        );

        if (!retry) return;
    } finally {
        button.disabled = false;

        if (detailsRequest === request) {
            detailsRequest = undefined;
        }
    }

    if (request.signal.aborted) return;

    if (retry) {
        await details(id, button);
        return;
    }

    document.getElementById('view-details-dialog').showModal();
}

document.getElementById('table-body').addEventListener('click', (event) => {
    const button = event.target.closest('button[data-details]');
    const row = button?.closest('tr[data-id]');

    if (row) {
        details(row.dataset.id, button);
    }
});

const paginationNav = document.getElementById('pagination');

paginationNav.addEventListener('click', async (event) => {
    const button = event.target.closest('button');
    if (!button || button.disabled || !pagination) return;

    const displayPagination = pagination;
    const { min_page, max_page, current_page } = displayPagination;

    let page;

    if (button.id === 'previous-btn') {
        page = current_page - 1;
    } else if (button.id === 'next-btn') {
        page = current_page + 1;
    } else if (button.id === 'page-info' || button.hasAttribute('data-page-prompt')) {
        page = await showPageNumber(min_page, max_page, current_page);
    } else {
        page = Number(button.dataset.page);
    }

    if (pagination !== displayPagination || !Number.isSafeInteger(page) || page < min_page || page > max_page
        || page === current_page) {
        return;
    }

    await loadEntries(page);
});

function applyFilters() {
    pagination = undefined;

    document.getElementById('page-info').textContent = 'Go to page';
    document.getElementById('page-numbers').replaceChildren();

    for (const button of paginationNav.querySelectorAll('button')) {
        button.disabled = true;
    }

    loadEntries(1);
}

form.addEventListener('submit', (event) => {
    event.preventDefault();

    appliedFilters.set('q', form.elements.namedItem('q').value);
    applyFilters();
});

const filterNames = ['action', 'sort', 'start_date', 'end_date'];

form.addEventListener('change', (event) => {
    const field = event.target;
    if (!filterNames.includes(field.name) || !field.reportValidity()) return;

    appliedFilters.set(field.name, field.value);
    applyFilters();
});

const urlParams = new URLSearchParams(window.location.search);

for (const [name] of new FormData(form)) {
    const savedValue = urlParams.get(name);
    if (savedValue === null) continue;

    const field = form.elements.namedItem(name);
    const defaultValue = field.value;
    field.value = savedValue;

    if (field instanceof HTMLSelectElement && field.selectedIndex === -1) {
        field.value = defaultValue;
    }
}

appliedFilters = new URLSearchParams(new FormData(form));

const page = Number(urlParams.get('page'));
await loadEntries(Number.isSafeInteger(page) && page >= 1 ? page : 1);

document.addEventListener('visibilitychange', checkForNewEntries);
window.setInterval(checkForNewEntries, 15_000);
