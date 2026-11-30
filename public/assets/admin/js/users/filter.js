import { formatDateTime } from '../helper.js';

const form = document.querySelector('#form');
const tableBody = document.querySelector('#table-body');
const searchBtn = document.querySelector('#search-btn');
const previousBtn = document.querySelector('#previous-page');
const nextBtn = document.querySelector('#next-page');
const pageInfo = document.querySelector('#page-info');
const pageInput = form.elements.namedItem('page');

let currentPage = 1;
let appliedFilters = new URLSearchParams(new FormData(form));

function showTableMessage(message) {
    tableBody.replaceChildren();

    const cell = tableBody.insertRow().insertCell();
    cell.colSpan = 6;
    cell.textContent = message;
}

async function loadUsers(page) {
    const params = new URLSearchParams(appliedFilters);
    params.set('page', String(page));

    searchBtn.disabled = true;
    previousBtn.disabled = true;
    nextBtn.disabled = true;
    showTableMessage('Loading users...');

    try {
        const response = await fetch(`/api/users/filter?${params}`);
        const { result, data } = await response.json();

        if (!response.ok || !result.success) {
            showTableMessage(result.message);
            return;
        }

        currentPage = data.current_page;
        pageInput.value = String(currentPage);
        pageInfo.textContent = `Page ${currentPage} of ${data.max_page}`;
        previousBtn.disabled = currentPage <= data.min_page;
        nextBtn.disabled = currentPage >= data.max_page;

        if (data.items.length === 0) {
            showTableMessage('No users match your filters.');
            return;
        }

        tableBody.replaceChildren();

        for (const user of data.items) {
            const row = tableBody.insertRow();
            const values = [
                user.username,
                user.email,
                user.role,
                user.last_logged_in ? formatDateTime(user.last_logged_in) : 'Never',
            ];

            for (const value of values) {
                row.insertCell().textContent = value ?? '—';
            }
        }
    } catch {
        showTableMessage('Unable to load users. Please try again.');
    } finally {
        searchBtn.disabled = false;
    }
}

form.addEventListener('submit', (event) => {
    event.preventDefault();
    appliedFilters = new URLSearchParams(new FormData(form));
    loadUsers(1);
});

previousBtn.addEventListener('click', () => loadUsers(currentPage - 1));
nextBtn.addEventListener('click', () => loadUsers(currentPage + 1));

loadUsers(1);
