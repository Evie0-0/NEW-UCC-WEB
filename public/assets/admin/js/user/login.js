import { api, showChoice } from '../../../helper.js';

// Format: [id]:[type]-[action]:[entityid]
const loginChannel = new BroadcastChannel(`user:login`);

function confirmLeave(event) {
    event.preventDefault();
    event.returnValue = true;
}

async function finishLogin(result, redirect) {
    window.removeEventListener('beforeunload', confirmLeave);
    window.location.replace(redirect);
}

loginChannel.addEventListener('message', ({ data }) => {
    if (data.type === 'login-success') {
        finishLogin(data.result, data.redirect);
    }
});

const form = document.getElementById('form');
const password = form.elements.namedItem('password');
const togglePassword = document.getElementById('toggle-password');

function togglePasswordVisibility(visible) {
    password.type = visible ? 'text' : 'password';
    togglePassword.textContent = visible ? '[Hidden]' : '[Visible]';
}

togglePassword.addEventListener('click', () => {
    togglePasswordVisibility(password.type === 'password');
});

const loginButton = form.elements.namedItem('login-btn');
const trackedFields = ['username', 'password'];

async function login() {
    loginButton.disabled = true;
    loginButton.textContent = 'Logging in...';

    togglePasswordVisibility(false);

    let retry = false;

    try {
        const fields = new FormData(form);

        const requestBody = new FormData();
        requestBody.set('body', JSON.stringify({
            username: fields.get('username'),
            password: fields.get('password')
        }));

        const response = await api(`/api/user/login`, {
            method: 'POST',
            headers: { 'Csrf-Token': fields.get('csrf_token') },
            body: requestBody
        });

        const { result, redo_password, redirect } = await response.json();

        if (!response.ok || !result.success) {
            if (redo_password) {
                password.value = '';
            }

            return;
        }

        loginChannel.postMessage({ type: 'login-success', result, redirect });

        await finishLogin(result, redirect);
    } catch {
        retry = await showChoice(
            'Something Went Wrong',
            'Unable to log in. Would you like to try again?',
            'Retry',
            'Cancel'
        );
    } finally {
        loginButton.textContent = 'Login';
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
