<?php
declare(strict_types=1);

namespace Middleware;

use Closure;
use Core\App;
use Core\MiddlewareInterface;
use RuntimeException;

final class RequireLogin implements MiddlewareInterface {
    public function handle(App $app, Closure $next): array {
        if (session_status() !== PHP_SESSION_ACTIVE && !session_start()) {
            throw new RuntimeException('Failed to start the session.');
        }

        if (isset($_SESSION['user']['id'])) {
            return $next();
        }

        $payload = $app->helper->payload(
            status: 401,
            message: 'Please sign in to continue.',
            title: 'Sign-In Required',
            additional: [
                'hint' => 'You must be signed in to view this page.',
                'action' => [
                    'label' => 'Login',
                    'url' => '/admin/user/login',
                ]
            ]
        );

        $path = explode('?', $_SERVER['REQUEST_URI'], 2)[0];

        return $app->error($path, $payload);
    }
}
