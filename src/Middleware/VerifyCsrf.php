<?php
declare(strict_types=1);

namespace Middleware;

use Closure;
use Core\App;
use Core\MiddlewareInterface;
use RuntimeException;

final class VerifyCsrf implements MiddlewareInterface {
    public function handle(App $app, Closure $next): array {
        if (session_status() !== PHP_SESSION_ACTIVE && !session_start()) {
            throw new RuntimeException('Failed to start the session.');
        }

        $expectedToken = $_SESSION['csrf_token'] ?? null;
        $submittedToken = $_SERVER['HTTP_CSRF_TOKEN'] ?? null;

        if (is_string($expectedToken) && $expectedToken !== '' && is_string($submittedToken)
            && hash_equals($expectedToken, $submittedToken)) {
            return $next();
        }

        $responsePayload = $app->helper->responsePayload(
            status: 403,
            message: 'Please reload the page and try again.',
            title: 'Request Verification Failed',
            additional: ['guide' => 'Please refresh the page and try again.']
        );

        $path = explode('?', $_SERVER['REQUEST_URI'], 2)[0];

        return $app->error($path, $responsePayload);
    }
}
