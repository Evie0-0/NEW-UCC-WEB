<?php
declare(strict_types=1);

use Controllers\PageController;
use Core\Router;
use Middleware\CheckMaintenance;
use Middleware\RedirectAuthenticated;
use Middleware\RequireAdminAccess;
use Middleware\RequireLogin;
use Middleware\ShowLoginToGuests;

return static function (Router $router): void {
    $router->group([CheckMaintenance::class], static function (Router $router): void {
        $router->get('/admin/', [PageController::class, 'adminDashboard'])
            ->middleware(ShowLoginToGuests::class, RequireAdminAccess::class);

        $router->get('/admin/login', [PageController::class, 'adminLogin'])
            ->middleware(RedirectAuthenticated::class);

        $router->group([RequireLogin::class], static function (Router $router): void {
            $router->get('/admin/logout', [PageController::class, 'adminLogout']);
            $router->get('/admin/post/', [PageController::class, 'adminPostFilter']);
            $router->get('/admin/post/create', [PageController::class, 'adminPostCreate']);

            $router->group([RequireAdminAccess::class], static function (Router $router): void {
                $router->get('/admin/users/', [PageController::class, 'adminUserManagement']);
                $router->get('/admin/audit/', [PageController::class, 'adminAuditLog']);
            });
        });
    });
};
