export async function api(endpoint, options) {
    const response = await fetch(endpoint, options);
    const { result } = await response.clone().json();

    if (!response.ok || !result.success) {
        showResult(result, 'OK');
    }

    if (response.status === 401) {
        window.location.replace('/admin/user/login');
    }

    return response;
}

export function showResult({ title, message }, label = null, timeoutMs = null) {
    const dialog = document.createElement('dialog');

    dialog.innerHTML = `
        <h2></h2>
        <p></p>
        <p role="timer" hidden></p>
        <form method="dialog">
            <button autofocus>OK</button>
        </form>
    `;

    dialog.querySelector('h2').textContent = title;
    dialog.querySelector('p').textContent = message;
    dialog.querySelector('button').textContent = label ?? 'OK';

    const countdown = dialog.querySelector('[role="timer"]');

    return new Promise((resolve) => {
        let countdownId;

        dialog.addEventListener('close', () => {
            clearInterval(countdownId);
            dialog.remove();
            resolve();
        }, { once: true });

        document.body.append(dialog);
        dialog.showModal()

        if (Number.isFinite(timeoutMs) && timeoutMs > 0) {
            const deadline = performance.now() + timeoutMs;

            const updateCountdown = () => {
                const remaningMs = deadline - performance.now();

                if (remaningMs <= 0) {
                    dialog.close();
                    return;
                }

                countdown.textContent = `Closes in ${Math.ceil(remaningMs / 1000)}s`;
            }

            countdown.hidden = false;
            updateCountdown();
            countdownId = setInterval(updateCountdown, 100);
        }
    });
}

export function showChoice(title, message, okLabel, cancelLabel) {
    const dialog = document.createElement('dialog');

    dialog.innerHTML = `
        <h2></h2>
        <p></p>
        <form method="dialog">
            <button type="submit" value="cancel" autofocus></button>
            <button type="submit" value="ok"></button>
        </form>
    `;

    dialog.querySelector('h2').textContent = title;
    dialog.querySelector('p').textContent = message;
    dialog.querySelector('[value="cancel"]').textContent = cancelLabel;
    dialog.querySelector('[value="ok"]').textContent = okLabel;

    return new Promise((resolve) => {
        dialog.addEventListener('close', () => {
            const confirmed = dialog.returnValue === 'ok';
            dialog.remove();
            resolve(confirmed);
        }, { once: true });

        document.body.append(dialog);
        dialog.showModal();
    });
}


let loadingIndicator;
let activeLoads = 0;

export function showLoading() {
    if (!loadingIndicator) {
        document.head.insertAdjacentHTML('beforeend', `
            <style>
                @media (prefers-reduced-motion: no-preference) {
                    #loading-indicator svg {
                        animation: loading-spin 0.9s linear infinite;
                    }
                }

                @keyframes loading-spin {
                    to { transform: rotate(360deg); }
                }
            </style>
        `);

        document.body.insertAdjacentHTML('beforeend', `
            <div id="loading-indicator" role="status" hidden
                style="position: fixed; top: 1rem; right: 1rem;
                       z-index: 1000; pointer-events: none;">
                <span style="display: inline-flex; align-items: center; gap: 0.5rem;">
                    <i data-lucide="loader-circle" aria-hidden="true"></i>
                    Loading...
                </span>
            </div>
        `);

        loadingIndicator = document.getElementById('loading-indicator');

        window.lucide?.createIcons({
            root: loadingIndicator,
            attrs: { width: '20', height: '20' }
        });
    }

    activeLoads += 1;
    loadingIndicator.hidden = false;
}

export function showPageDialog(currentPage, maxPage) {
    const dialog = document.createElement('dialog');

    dialog.innerHTML = `
        <h4>Go to page</h4>

        <form method="dialog">
            <input type="number min="1" step="1" required autofocus>

            <button type="submit" value="cancel" formnovalidate>Cancel</button>
            <button type="submit" value="go">Go</button>
        </form>
    `;

    const input = dialog.querySelector('input');
    input.max = String(maxPage);
    input.value = String(currentPage);

    return new Promise((resolve) => {
        dialog.addEventListener('close', () => {
            const page = dialog.returnValue === 'go' ? input.valueAsNumber : null;
            dialog.remove();
            resolve(page);
        }, { once: true });

        document.body.append(dialog);
        dialog.showModal();
    });
}

export function hideLoading() {
    if (activeLoads === 0) return;

    activeLoads -= 1;
    loadingIndicator.hidden = activeLoads === 0;
}

export function formatDateTime(value) {
    if (!value) {
        return '—';
    }

    const parts = /^(\d{4}-\d{2}-\d{2})[ T]([01]\d|2[0-3]):([0-5]\d)(:[0-5]\d)?$/.exec(value);

    if (!parts) {
        return value;
    }

    const [, date, hours, minutes, seconds = ''] = parts;
    const hour = Number(hours);
    const period = hour < 12 ? 'AM' : 'PM';
    const displayHour = hour % 12 || 12;

    return `${date} ${displayHour}:${minutes}${seconds} ${period}`;
}
