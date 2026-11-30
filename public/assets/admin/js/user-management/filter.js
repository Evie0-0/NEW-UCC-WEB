import { api, formatDateTime, showChoice, showResult } from '../helper.js';

const form = document.getElementById('form');
const tableBody = document.getElementById('table-body');
const columns = ['username', 'email', 'role', 'last_logged_in'];

function showTableMessage(message) {
    tableBody.replaceChildren();

    const cell = tableBody.insertRow().insertCell();
    cell.colSpan = columns.length + 1;
    cell.textContent = message;
}

function renderRows(users) {
    if (users.length === 0) {
        showTableMessage('No users match your filters.');
        return;
    }

    const actionsTemplate = document.getElementById('row-actions');
    tableBody.replaceChildren();

    for (const user of users) {
        const row = tableBody.insertRow();
        row.dataset.id = String(user.id);

        for (const column of columns) {
            const value = user[column];

            row.insertCell().textContent = column === 'last_logged_in'
                ? (value ? formatDateTime(value) : 'Never')
                : (value ?? '—');
        }

        const actions = actionsTemplate.content.cloneNode(true);
        const isActive = Number(user.active) === 1;

        actions.querySelector('[data-activate]').hidden = isActive;
        actions.querySelector('[data-deactivate]').hidden = !isActive;

        row.insertCell().append(actions);
    }
}

tableBody.addEventListener('click', (event) => {
    const button = event.target.closest('button');
    const row = button?.closest('tr[data-id]');
    if (!row) return;

    const id = row.dataset.id;

    if (button.matches('[data-preview]')) {
        previewUser(id);
    } else if (button.matches('[data-activate]')) {
        changeUserStatus(id, 'active', button);
    } else if (button.matches('[data-deactivate]')) {
        changeUserStatus(id, 'inactive', button);
    }
});

let previewRequest;

async function previewUser(id) {
    previewRequest?.abort();

    const request = new AbortController();
    previewRequest = request;

    try {
        const params = new URLSearchParams({ id });
        const response = await api(`/api/users/preview?${params}`, {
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
            ['User ID', data.id],
            ['Username', data.username],
            ['Email', data.email],
            ['Role', data.role],
            ['Status', Number(data.active) === 1 ? 'Active' : 'Inactive'],
            ['Last Login', data.last_logged_in ? formatDateTime(data.last_logged_in) : 'Never']
        ];

        details.replaceChildren();

        for (const [label, value] of fields) {
            const term = document.createElement('dt');
            term.textContent = label;

            const description = document.createElement('dd');
            description.textContent = value ?? '—';

            details.append(term, description);
        }

        document.getElementById('preview').showModal();
    } catch {
        if (!request.signal.aborted) {
            await showResult({
                title: 'User Preview',
                message: 'Unable to load the selected user.'
            }, 'OK');
        }
    }
}

async function changeUserStatus(id, status, button) {
    const action = status === 'active' ? 'Activate' : 'Deactivate';

    const confirmed = await showChoice(
        `${action} User`,
        `Do you want to ${action.toLowerCase()} this user?`,
        action,
        'Cancel'
    );

    if (!confirmed) return;

    const csrfToken = document.getElementById('csrf-token').value;

    if (!csrfToken) {
        await showResult({
            title: 'Unable to Change Status',
            message: 'The page is missing its request verification token.'
        }, 'OK');
        return;
    }

    button.disabled = true;

    try {
        const response = await api('/api/users/status', {
            method: 'POST',
            headers: { 'Csrf-Token': csrfToken },
            body: new URLSearchParams({ id, status })
        });
        const { result } = await response.json();

        if (!response.ok || !result.success) {
            await showResult(result, 'OK');
            return;
        }

        await loadUsers(currentPage, true);
        await showResult(result, 'OK');
    } catch {
        await showResult({
          title: 'Unable to Change Status',
          message: 'The user’s status could not be updated.'
      }, 'OK');
    } finally {
        button.disabled = false;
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
    loadUsers(pageInput.valueAsNumber, true);
});

previousButton.addEventListener('click', () => {
    loadUsers(pagination.current_page - 1, true);
});

nextButton.addEventListener('click', () => {
    loadUsers(pagination.current_page + 1, true);
});

let currentPage = 1;
let appliedFilters;
let activeRequest;

async function loadUsers(page, updateUrl = false) {
    activeRequest?.abort();

    const request = new AbortController();
    activeRequest = request;
    currentPage = page;

    const params = new URLSearchParams(appliedFilters);
    params.set('page', String(page));

    const apiUrl = new URL(form.getAttribute('action'), document.baseURI);
    apiUrl.search = params.toString();

    const pageInfo = document.getElementById('page-info');
    pagination = null;
    pageInfo.textContent = '';
    updateControls(true);
    showTableMessage('Loading users...');

    try {
        const response = await api(apiUrl, { signal: request.signal });
        const { result, data, current_page, min_page, max_page, total_items } = await response.json();

        if (request.signal.aborted) return;

        if (!response.ok || !result.success) {
            showTableMessage(result.message);
            await showResult(result, 'OK');
            return;
        }

        currentPage = current_page;
        pagination = { current_page, min_page, max_page };

        pageInput.min = String(min_page);
        pageInput.max = String(max_page);
        pageInput.value = String(current_page);

        const label = total_items === 1 ? 'result' : 'results';
        pageInfo.textContent = `Page ${current_page} of ${max_page}
            · ${total_items.toLocaleString()} total ${label}`;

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
            showTableMessage('Unable to load users. Please try again.');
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
    loadUsers(1, true);
});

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
    loadUsers(Number.isSafeInteger(page) && page >= 1 ? page : 1);
}

window.addEventListener('popstate', restoreFromUrl);
restoreFromUrl();

document.getElementById('create-btn').addEventListener('click', () => {
    window.location.assign('/admin/users/create');
});
