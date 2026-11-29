import { showResult, showUnexpectedError } from '../helper.js';

const form = document.querySelector('#form');
const cancelBtn = form.elements.namedItem('cancel_btn');
const logoutBtn = form.elements.namedItem('logout_btn');

async function logout() {
    const fields = new FormData(form);
    cancelBtn.disabled = true;
    logoutBtn.disabled = true;

    let retry = false;

    try {
        const response = await fetch('/api/users/logout', {
            method: 'POST',
            headers: {
                'Csrf-Token': fields.get('csrf_token')
            }
        });

        const { result, redirect } = await response.json();

        if (!result.success) {
            await showResult(result, 'OK');
            return;
        }

        await showResult(result, 'OK', 3000);
        window.location.href = redirect;
    } catch {
        retry = await showUnexpectedError();
    } finally {
        cancelBtn.disabled = false;
        logoutBtn.disabled = false;
    }

    if (retry) {
        form.requestSubmit();
    }
}

form.addEventListener('submit', (event) => {
    event.preventDefault();
    logout();
});

cancelBtn.addEventListener('click', () => {
    window.location.href = '/admin/';
});
