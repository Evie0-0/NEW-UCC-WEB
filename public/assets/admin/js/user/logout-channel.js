export const logoutChannel = new BroadcastChannel('ucc:user:logout');

const loginPath = '/admin/user/login';

logoutChannel.addEventListener('message', ({ data }) => {
    if (data === 'logout-success' && window.location.pathname !== loginPath) {
        window.location.replace(loginPath);
    }
});
