import { api, showChoice, showResult } from '../helper.js';
import { logoutChannel } from './logout-channel.js';

const form = document.getElementById('form');
const cancelBtn = document.getElementById('cancel-btn');
const logoutBtn = document.getElementById('logout-btn');

async function logout() {
    const fields = new FormData(form);
    cancelBtn.disabled = true;
    logoutBtn.disabled = true;

    let retry = false;

    try {
        const response = await api(form.action, {
            method: form.method,
            headers: { 'Csrf-Token': fields.get('csrf_token') }
        });

        const { result, redirect } = await response.json();

        if (!result.success) {
            await showResult(result, 'OK');
            return;
        }

        logoutChannel.postMessage('logout-success');

        await showResult(result, 'OK', 3000);
        window.location.replace(redirect);
    } catch {
        retry = await showChoice(
            'Something Went Wrong',
            'An unexpected error occurred. Would you like to try again?',
            'Retry',
            'OK'
        );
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
