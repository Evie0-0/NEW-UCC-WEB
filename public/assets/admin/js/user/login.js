import { api, showChoice, showResult } from "../helper.js";

const form = document.getElementById('form');
const username = form.elements.namedItem('username');
const usernameKey = 'ucc:user:login:username';

username.value = localStorage.getItem(usernameKey) ?? username.value;

username.addEventListener('input', () => {
    localStorage.setItem(usernameKey, username.value);
});

window.addEventListener('storage', (event) => {
    if (event.storageArea === localStorage && event.key === usernameKey) {
        username.value = event.newValue ?? '';
    }
});

const password = form.elements.namedItem('password');

function warnBeforeLeaving(event) {
    if (username.value !== '' || password.value !== '') {
        event.preventDefault();
    }
}
window.addEventListener('beforeunload', warnBeforeLeaving);

const loginChannel = new BroadcastChannel('ucc:user:login');

async function finishLogin(redirect) {
    localStorage.removeItem('ucc:user:login:username');
    form.reset();
    window.location.replace(redirect);
}

loginChannel.addEventListener('message', async ({ data }) => {
    if (data?.type !== 'login-success') return;

    await finishLogin(data.redirect);
});

const loginBtn = document.getElementById('login-btn');

async function login() {
    const formFields = new FormData(form);
    loginBtn.disabled = true;
    let retry = false;

    try {
        const response = await api(form.action, {
            method: form.method,
            headers: { 'Csrf-Token': formFields.get('csrf_token') },
            body: formFields
        });

        const { result, redo_password: redoPassword, redirect } = await response.json();

        if (!result.success) {
            if (redoPassword === true) {
                password.value = '';
            }

            await showResult(result, 'OK');
            return;
        }

        loginChannel.postMessage({ type: 'login-success', redirect });
        await showResult(result, 'OK', 5000);
        await finishLogin(redirect);
    } catch {
        retry = await showChoice(
            'Something Went Wrong',
            'An unexpected error occurred. Would you like to try again?',
            'Retry',
            'OK'
        );
    } finally {
        loginBtn.disabled = false;
    }

    if (retry) {
        form.requestSubmit();
    }
}

form.addEventListener('submit', async (event) => {
    event.preventDefault();
    login();
});
