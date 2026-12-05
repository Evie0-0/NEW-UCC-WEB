import { showPageDialog } from '../../../helper.js';
import { api, formatDateTime, showResult } from '../../../helper.js';

await showPageDialog(1, 10);

const form = document.getElementById('form');

async function loadAuditActions() {
    try {
        const response = await api('/api/audit/actions');
        const { result, data } = await response.json();

        if (!result.success) {
            await showResult(result, 'OK');
            return;
        }

        const actionSelect = form.elements.namedItem('action');

        for (const action of data) {
            actionSelect.add(new Option(action, action));
        }
    } catch {
        await showResult({
            title: 'Audit Actions',
            message: 'Unable to load audit actions.'
        });
    }
}

const tableBody = document.getElementById('table-body');
const columns = ['action', 'description', 'entity_type', 'actor_username', 'created_at'];

function showTableMessage(message) {
    tableBody.replaceChildren();

    const cell = tableBody.insertRow().insertCell();
    cell.colSpan = columns.length + 1;
    cell.textContent = message;
}

function renderRows(logs) {
    if (logs.length === 0) {
        showTableMessage('No audit logs match your filters.');
        return;
    }

    const actionsTemplate = document.getElementById('row-actions');
    tableBody.replaceChildren();

    for (const log of logs) {
        const row = tableBody.insertRow();
        row.dataset.id = String(log.id);

        for (const column of columns) {
            const value = log[column];

            row.insertCell().textContent = column === 'created_at'
                ? formatDateTime(value)
                : (value ?? '-');
        }

        const actions = actionsTemplate.content.cloneNode(true);
        row.insertCell().append(actions);
    }
}

tableBody.addEventListener('click', (event) => {
    const previewButton = event.target.closest('button[data-preview]');
    if (!previewButton) return;

    const row = previewButton.closest('tr[data-id]');
    if (!row) return;

    previewAuditLog(row.dataset.id);
});

let previewRequest;

async function previewAuditLog(id) {
    previewRequest?.abort();

    const request = new AbortController();
    previewRequest = request;

    try {
        const params = new URLSearchParams({ id });
        const response = await api(`/api/audit/preview?${params}`, {
            signal: request.signal
        });
        const { result, data } = await response.json();

        if (request.signal.aborted) return;

        if (!response.ok || !result.success) {
            await showResult(result, 'OK');
            return;
        }

        const details = document.getElementById('preview-details');
        const fields = [
            ['Log ID', data.id],
            ['Action', data.action],
            ['Description', data.description],
            ['Entity ID', data.entity_id],
            ['Entity Type', data.entity_type],
            ['Actor ID', data.actor_id],
            ['Actor', data.actor_username],
            ['Date and Time', formatDateTime(data.created_at)]
        ];

        details.replaceChildren();

        for (const [label, value] of fields) {
            const term = document.createElement('dt');
            term.textContent = label;

            const description = document.createElement('dd');
            description.textContent = value ?? '-';

            details.append(term, description);
        }

        document.getElementById('preview').showModal();
    } catch {
        if (!request.signal.aborted) {
            await showResult({
                title: 'Audit Log Preview.',
                message: 'Unable to load the selected audit log.'
            }, 'OK');
        }
    }
}

const paginationForm = document.getElementById('pagination-form');
const pageInput = paginationForm.elements.namedItem('page');
const previousButton = document.getElementById('previous-page-btn');
const nextButton = document.getElementById('next-page-btn');
let pagination = null;

function updateControls(loading) {
    document.getElementById('search-btn').disabled = loading;

    const disabled = loading || !pagination;

    previousButton.disabled = disabled || pagination.current_page <= pagination.min_page;
    nextButton.disabled = disabled || pagination.current_page >= pagination.max_page;
    pageInput.disabled = disabled;
    document.getElementById('go-to-page-btn').disabled = disabled;
}

paginationForm.addEventListener('submit', (event) => {
    event.preventDefault();
    loadAuditLogs(pageInput.valueAsNumber, true);
});

previousButton.addEventListener('click', () => {
    loadAuditLogs(pagination.current_page - 1, true);
});

nextButton.addEventListener('click', () => {
    loadAuditLogs(pagination.current_page + 1, true);
});

let appliedFilters;
let activeRequest;

async function loadAuditLogs(page, updateUrl = false) {
    activeRequest?.abort();

    const request = new AbortController();
    activeRequest = request;

    const params = new URLSearchParams(appliedFilters);
    params.set('page', String(page));

    const apiUrl = new URL(form.getAttribute('action'), document.baseURI);
    apiUrl.search = params.toString();

    const pageInfo = document.getElementById('page-info');
    pagination = null;
    pageInfo.textContent = '';
    updateControls(true);
    showTableMessage('Loading audit logs...');

    try {
        const response = await api(apiUrl, { signal: request.signal });
        const { result, data, current_page, min_page, max_page, total_items } = await response.json();

        if (request.signal.aborted) return;

        if (!response.ok || !result.success) {
            showTableMessage(result.message);
            await showResult(result, 'OK');
            return;
        }

        pagination = { current_page, min_page, max_page };

        pageInput.min = String(min_page);
        pageInput.max = String(max_page);
        pageInput.value = String(current_page);

        const label = total_items === 1 ? 'result' : 'results';
        pageInfo.textContent = `Page ${current_page} of ${max_page}
            . ${total_items.toLocaleString()} total ${label}`;

        renderRows(data);

        if (updateUrl) {
            params.set('page', String(current_page));

            const pageUrl = new URL(window.location.href);
            pageUrl.search = params.toString();

            if (pageUrl.href !== window.location.href) {
                history.pushState(null, '', pageUrl);
            }
        }
    } catch {
        if (!request.signal.aborted) {
            showTableMessage('Unable to load audit logs. Please try again.');
        }
    } finally {
        if (activeRequest === request) {
            updateControls(false);
        }
    }
}

form.addEventListener('submit', (event) => {
    event.preventDefault();
    appliedFilters = new URLSearchParams(new FormData(form));
    loadAuditLogs(1, true);
})

const defaults = new URLSearchParams(new FormData(form));

function restoreFromUrl() {
    const params = new URLSearchParams(window.location.search);

    for (const [name, defaultValue] of defaults) {
        const field = form.elements.namedItem(name);
        field.value = params.get(name) ?? defaultValue;

        if (field instanceof HTMLSelectElement && field.selectedIndex === -1) {
            field.value = defaultValue;
        }
    }

    appliedFilters = new URLSearchParams(new FormData(form));

    const page = Number(params.get('page'));
    loadAuditLogs(Number.isSafeInteger(page) && page >= 1 ? page : 1);
}

await loadAuditActions();
window.addEventListener('popstate', restoreFromUrl);
restoreFromUrl();
