<?php
declare(strict_types=1);

use Controllers\AuditLogController;
use Controllers\PostController;
use Controllers\UserController;
use Core\Router;
use Middleware\CheckMaintenance;
use Middleware\CheckSessionVersion;
use Middleware\RequireLogin;
use Middleware\RequireRoleAccess;
use Middleware\RequireSuperadminAccess;
use Middleware\VerifyCsrf;

return static function (Router $router): void {
    $router->group([CheckMaintenance::class, CheckSessionVersion::class], static function (Router $router): void {
        $router->get('/api/posts/filter', [PostController::class, 'filter'])
            ->middleware(RequireLogin::class);

        $router->group([VerifyCsrf::class], static function (Router $router): void {
            $router->post('/api/user/login', [UserController::class, 'login']);

            $router->group([RequireLogin::class], static function (Router $router): void {
                $router->post('/api/user/logout', [UserController::class, 'logout']);

                $router->group([RequireRoleAccess::class], static function (Router $router): void {
                    $router->post('/api/users/status', [UserController::class, 'changeStatus']);
                });
            });
        });

        $router->group([RequireLogin::class, RequireSuperadminAccess::class], static function (Router $router): void {
            $router->get('/api/audit/filter-options', [AuditLogController::class, 'filterOptions']);
            $router->get('/api/audit/entries', [AuditLogController::class, 'entries']);
            $router->get('/api/audit/count', [AuditLogController::class, 'count']);
            $router->get('/api/audit/entry', [AuditLogController::class, 'entry']);
            $router->get('/api/users/filter', [UserController::class, 'filter']);
            $router->get('/api/users/preview', [UserController::class, 'preview']);
        });
    });
};
