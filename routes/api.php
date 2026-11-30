<?php
declare(strict_types=1);

use Controllers\AuditLogController;
use Controllers\PostController;
use Controllers\UserController;
use Core\Router;
use Middleware\CheckMaintenance;
use Middleware\RequireAdminAccess;
use Middleware\RequireLogin;
use Middleware\VerifyCsrf;

return static function (Router $router): void {
    $router->group([CheckMaintenance::class], static function (Router $router): void {
        $router->get('/api/posts/filter', [PostController::class, 'filter'])
            ->middleware(RequireLogin::class);

        $router->group([VerifyCsrf::class], static function (Router $router): void {
            $router->post('/api/user/login', [UserController::class, 'login']);

            $router->group([RequireLogin::class], static function (Router $router): void {
                $router->post('/api/users/logout', [UserController::class, 'logout']);

                $router->group([RequireAdminAccess::class], static function (Router $router): void {
                });
            });
        });

        $router->group([RequireLogin::class, RequireAdminAccess::class], static function (Router $router): void {
            $router->get('/api/users/filter', [UserController::class, 'filter']);
            $router->get('/api/audit/filter', [AuditLogController::class, 'filter']);
        });
    });
};
