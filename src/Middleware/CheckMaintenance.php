<?php
declare(strict_types=1);

namespace Middleware;

use Closure;
use Core\App;
use Core\MiddlewareInterface;

final class CheckMaintenance implements MiddlewareInterface {
    public function handle(App $app, Closure $next): array {
        $message = $app->maintenanceMessage();

        if ($message === null) {
            return $next();
        }

        $responsePayload = $app->helper->responsePayload(
            status: 503,
            message: $message,
            title: 'Currently down for maintenance',
            additional: ['guide' => 'Refresh the page to check for availability.']
        );

        $path = explode('?', $_SERVER['REQUEST_URI'], 2)[0];

        return $app->error($path, $responsePayload);
    }
}
