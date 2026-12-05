<?php
declare(strict_types=1);

namespace Middleware;

use Closure;
use Core\App;
use Core\MiddlewareInterface;

final class RequireRoleAccess implements MiddlewareInterface {
    public function handle(App $app, Closure $next): array {
        $role = $_SESSION['user']['role'] ?? null;

        if (in_array($role, ['admin', 'superadmin'], true)) {
            return $next();
        }

        $responsePayload = $app->helper->responsePayload(
            status: 403,
            message: 'Your account does not have the permission to access this page.',
            title: 'Access Denied',
            additional: ['guide' => 'If you still need access, please contact your system administrator for assistance.']
        );

        return $app->error($_SERVER['REQUEST_URI'], $responsePayload);
    }
}
