<?php
declare(strict_types=1);


namespace Middleware;

use Closure;
use Core\App;
use Core\MiddlewareInterface;
use RuntimeException;

final class RedirectAuthenticated implements MiddlewareInterface {
    public function handle(App $app, Closure $next): array {
        if (session_status() !== PHP_SESSION_ACTIVE && !session_start()) {
            throw new RuntimeException('Failed to start the session.');
        }

        if (!isset($_SESSION['user']['id'])) {
            return $next();
        }

        return [
            'status' => 302,
            'headers' => ['Location' => '/admin/'],
            'body' => ''
        ];
    }
}
