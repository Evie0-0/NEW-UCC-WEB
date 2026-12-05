import { api, hideLoading, showChoice, showLoading, showResult } from '../../../helper.js';

// Format: [id]:[type]-[action]:[entityid]
const loginChannel = new BroadcastChannel(`user:login`);

function confirmLeave(event) {
    event.preventDefault();
    event.returnValue = true;
}

async function finishLogin(result, redirect) {
    window.removeEventListener('beforeunload', confirmLeave);
    await showResult(result, 'OK', 5000);
    window.location.replace(redirect);
}

loginChannel.addEventListener('message', ({ data }) => {
    if (data.type === 'login-success') {
        finishLogin(data.result, data.redirect);
    }
});

const form = document.getElementById('form');
const loginButton = form.elements.namedItem('login-btn');
const trackedFields = ['username', 'password'];

async function login() {
    loginButton.disabled = true;
    let retry = false;

    try {
        const fields = new FormData(form);
        const requestBody = new FormData();

        requestBody.set('body', JSON.stringify({
            username: fields.get('username'),
            password: fields.get('password')
        }));

        showLoading();

        const response = await api(`/api/user/login`, {
            method: 'POST',
            headers: { 'Csrf-Token': fields.get('csrf_token') },
            body: requestBody
        }).finally(hideLoading);

        const { result, redo_password, redirect } = await response.json();

        if (!response.ok || !result.success) {
            if (redo_password) {
                form.elements.namedItem('password').value = '';
            }

            return;
        }

        loginChannel.postMessage({ type: 'login-success', result, redirect });
        await finishLogin(result, redirect);
    } catch {
        retry = await showChoice(
            'Something Went Wrong',
            'Unable to log in. Please try again.',
            'Retry',
            'Cancel'
        );
    } finally {
        loginButton.disabled = false;
    }

    if (retry) {
        await login();
    }
}

form.addEventListener('input', (event) => {
    if (trackedFields.includes(event.target.name)) {
        window.addEventListener('beforeunload', confirmLeave);
    }
});

form.addEventListener('submit', async (event) => {
    event.preventDefault();
    login();
});
