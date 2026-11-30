<?php
declare(strict_types=1);

namespace Middleware;

use Closure;
use Core\App;
use Core\MiddlewareInterface;
use Repositories\UserRepository;
use RuntimeException;

final class CheckSessionVersion implements MiddlewareInterface {
    public function handle(App $app, Closure $next): array {
        if (session_status() !== PHP_SESSION_ACTIVE && !session_start()) {
            throw new RuntimeException('Failed to start the session.');
        }

        $userId = $_SESSION['user']['id'] ?? null;

        if ($userId === null) {
            return $next();
        }

        $repository = new UserRepository($app->db());
        $storedUser = $repository->getSessionState(id: (int) $userId);
        $sessionVersion = (int) ($_SESSION['user']['session_version'] ?? 0);

        if ($storedUser !== false && (int) $storedUser['active'] === 1 &&
            (int) $storedUser['session_version'] === $sessionVersion) {
            return $next();
        }

        $cookieName = session_name();
        $cookie = session_get_cookie_params();

        $_SESSION = [];

        if (!session_destroy()) {
            throw new RuntimeException('Failed to destroy the session.');
        }

        setcookie($cookieName, '', [
            'expires' => time() - 3600,
            'path' => $cookie['path'],
            'domain' => $cookie['domain'],
            'secure' => $cookie['secure'],
            'httponly' => $cookie['httponly'],
            'samesite' => $cookie['samesite'],
        ]);


        $payload = $app->helper->payload(
            status: 401,
            message: 'Your session has ended. Please log in again.',
            title: 'Login Required',
            additional: [
                'action' => [
                    'label' => 'Login',
                    'url' => '/admin/user/login'
                ]
            ]
        );

        $path = explode('?', $_SERVER['REQUEST_URI'], 2)[0];

        return $app->error($path, $payload);
    }
}
