import { api, showChoice, showResult } from '../../../helper.js';

const form = document.getElementById('form');
const draftFields = new Set(['username']);
const key = `ucc:user:login`;

function applyDraft(saved) {
    const draft = saved === null ? {} : JSON.parse(saved);

    for (const name of draftFields) {
        const field = form.elements.namedItem(name);
        field.value = draft[name] ?? '';
    }
}

async function startDraftSync() {
    if (localStorage.getItem(key) !== null) {
        const choiceKey = `${key}:restore`;
        let choice = sessionStorage.getItem(choiceKey);

        if (choice === null) {
            const confirmed = await showChoice(
                'Saved Draft Found',
                'Would you like to restore the saved username?',
                'Yes',
                'No'
            );

            choice = confirmed ? 'yes' : 'no';
            sessionStorage.setItem(choiceKey, choice);
        }

        if (choice === 'yes') {
            applyDraft(localStorage.getItem(key));
        }
    }

    window.addEventListener('storage', (event) => {
        if (event.storageArea === localStorage && event.key === key) {
            applyDraft(event.newValue);
        }
    });
}

startDraftSync();

function confirmLeave(event) {
    event.preventDefault();
    event.returnValue = true;
}

form.addEventListener('input', (event) => {
    const name = event.target.name;
    const shouldSave = draftFields.has(name);

    if (shouldSave || name === 'password') {
        window.addEventListener('beforeunload', confirmLeave);
    }

    if (!shouldSave) return;

    const fields = new FormData(form);
    const draft = Object.fromEntries([...fields].filter(([name]) => draftFields.has(name)));

    localStorage.setItem(key, JSON.stringify(draft));
});

const loginChannel = new BroadcastChannel(`ucc:user:login`);

async function finishLogin(result, redirect) {
    sessionStorage.removeItem(`${key}:restore`)
    window.removeEventListener('beforeunload', confirmLeave);
    await showResult(result, 'OK', 5000);
    window.location.replace(redirect);
}

loginChannel.addEventListener('message', ({ data }) => {
    if (data?.type === 'login-success') {
        finishLogin(data.result, data.redirect);
    }
});

const loginButton = document.getElementById('login-btn');

async function login() {
    loginButton.disabled = true;
    let retry = false;

    try {
        const fields = new FormData(form);
        const body = new FormData();

        body.set('body', JSON.stringify({
            username: fields.get('username'),
            password: fields.get('password')
        }));

        const response = await api('/api/user/login', {
            method: 'POST',
            headers: { 'Csrf-Token': fields.get('csrf_token') },
            body: body
        });
        const { result, redo_password: redoPassword, redirect } = await response.json();

        if (!response.ok || !result.success) {
            if (redoPassword) {
                form.elements.namedItem('password').value = '';
            }

            return;
        }

        localStorage.removeItem(key);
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

form.addEventListener('submit', async (event) => {
    event.preventDefault();
    login();
});
