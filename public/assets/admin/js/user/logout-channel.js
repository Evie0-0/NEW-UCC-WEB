import { showResult } from '../../../helper.js';

export const logoutChannel = new BroadcastChannel(`ucc:user:logout`);

const loginPath = '/admin/user/login';

logoutChannel.addEventListener('message', async ({ data }) => {
    if (data?.type === 'logout-success' && window.location.pathname !== loginPath) {
        await showResult({
            title: 'Logged Out',
            message: 'You logged out in another tab.'
        }, 'OK', 3000);

        window.location.replace(loginPath);
    }
});
