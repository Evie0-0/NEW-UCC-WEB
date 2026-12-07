export async function api(endpoint, options) {
    const response = await fetch(endpoint, options);
    const { result } = await response.clone().json();

    if (!response.ok || !result.success) {
        showMessage(result, 'OK');
    }

    if (response.status === 401) {
        window.location.replace('/admin/user/login');
    }

    return response;
}

export function showMessage({ title, message }, label = null, timeoutMs = null) {
    const dialog = document.createElement('dialog');

    dialog.innerHTML = `
        <h2></h2>
        <p></p>
        <p role="timer" hidden></p>
        <form method="dialog">
            <button type="submit" value="ok" autofocus>OK</button>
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
            const shouldContinue = dialog.returnValue === 'ok' || dialog.returnValue === 'timeout';
            dialog.remove();
            resolve(shouldContinue);
        }, { once: true });

        document.body.append(dialog);
        dialog.showModal()

        if (Number.isFinite(timeoutMs) && timeoutMs > 0) {
            const deadline = performance.now() + timeoutMs;

            const updateCountdown = () => {
                const remaningMs = deadline - performance.now();

                if (remaningMs <= 0) {
                    dialog.close('timeout');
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

export function showPageNumber(minPage, maxPage, currentPage) {
    const dialog = document.createElement('dialog');

    dialog.innerHTML = `
        <form method="dialog">
            <div style="display: flex; align-items: center; justify-content: space-between;" ">
                <h4>Go to page</h4>
                <button type="submit" value="close" formnovalidate>[Close]</button>
            </div>
            <span></span>
            <div>
                <input type="number" name="page" step="1" autofocus required style="min-width: 5rem;">
                <button type="submit" value="go">Go</button>
            </div>
        </form>
    `;

    const input = dialog.querySelector('input');
    input.min = String(minPage);
    input.max = String(maxPage);
    input.placeholder = `Currently at Page ${currentPage}`;
    dialog.querySelector('span').textContent = `Page number (${minPage}-${maxPage})`;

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
