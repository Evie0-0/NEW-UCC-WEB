import { api, showChoice } from '../../../helper.js';
import { logoutChannel } from './logout-channel.js';

const form = document.getElementById('form');
const cancelLink = document.getElementById('cancel-link');
const logoutButton = document.getElementById('logout-btn');

async function logout() {
    const cancelHref = cancelLink.getAttribute('href');
    cancelLink.removeAttribute('href');

    logoutButton.disabled = true;
    logoutButton.textContent = 'Logging out...';

    let retry = false;

    try {
        const fields = new FormData(form);

        const response = await api(`/api/user/logout`, {
            method: 'POST',
            headers: { 'Csrf-Token': fields.get('csrf_token') }
        });

        const { result, redirect } = await response.json();

        if (!response.ok || !result.success) {
            return;
        }

        logoutChannel.postMessage({ type: 'logout-success' });

        window.location.replace(redirect);
    } catch {
        retry = await showChoice(
            'Something Went Wrong',
            'Unable to log out. Would you like to try again?',
            'Retry',
            'OK'
        );
    } finally {
        cancelLink.setAttribute('href', cancelHref);

        logoutButton.disabled = false;
        logoutButton.textContent = 'Logout';
    }

    if (retry) {
        await logout();
    }
}

form.addEventListener('submit', async (event) => {
    event.preventDefault();
    logout();
});
