<?php
declare(strict_types=1);

use Controllers\PageController;
use Core\Router;
use Middleware\CheckMaintenance;
use Middleware\CheckSessionVersion;
use Middleware\RedirectAuthenticated;
use Middleware\RequireLogin;
use Middleware\RequireRoleAccess;
use Middleware\RequireSuperadminAccess;
use Middleware\ShowLoginToGuests;

return static function (Router $router): void {
    $router->group([CheckMaintenance::class, CheckSessionVersion::class], static function (Router $router): void {
        $router->get('/admin/', [PageController::class, 'adminDashboard'])
            ->middleware(ShowLoginToGuests::class, RequireRoleAccess::class);

        $router->get('/admin/user/login', [PageController::class, 'adminUserLogin'])
            ->middleware(RedirectAuthenticated::class);

        $router->group([RequireLogin::class], static function (Router $router): void {
            $router->group([RequireRoleAccess::class], static function (Router $router): void {
                $router->get('/admin/user/logout', [PageController::class, 'adminUserLogout']);
                $router->get('/admin/post/', [PageController::class, 'adminPostFilter']);
                $router->get('/admin/post/create', [PageController::class, 'adminPostCreate']);
            });

            $router->group([RequireSuperadminAccess::class], static function (Router $router): void {
                $router->get('/admin/settings', [PageController::class, 'adminSettings']);
                $router->get('/admin/users/', [PageController::class, 'adminUserManagementIndex']);
                $router->get('/admin/users/create', [PageController::class, 'adminUserManagementCreate']);
                $router->get('/admin/audit/', [PageController::class, 'adminAuditLogIndex']);
            });
        });
    });
};
