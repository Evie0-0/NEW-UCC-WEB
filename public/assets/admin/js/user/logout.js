import { api, showChoice, showResult } from '../../../helper.js';
import { logoutChannel } from './logout-channel.js';

const form = document.getElementById('form');
const cancelLink = document.getElementById('cancel-link');
const logoutButton = document.getElementById('logout-btn');

async function logout() {
    const cancelHref = cancelLink.getAttribute('href');
    cancelLink.removeAttribute('href');
    logoutButton.disabled = false;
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
        await showResult({
            title: 'Logged Out',
            message: 'You logged out in another tab.'
        }, 'OK', 3000);
        window.location.replace(redirect);
    } catch {
        retry = await showChoice(
            'Something Went Wrong',
            'Unable to log out. Would you like to try again?.',
            'Retry',
            'OK'
        );
    } finally {
        cancelLink.setAttribute('href', cancelHref);
        logoutButton.disabled = false;
    }

    if (retry) {
        logout();
    }
}

form.addEventListener('submit', async (event) => {
    event.preventDefault();
    logout();
});
