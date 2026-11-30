<?php
declare(strict_types=1);

namespace Controllers;

use Core\App;
use Repositories\AuditLogRepository;
use Services\AuditLogService;

final class PageController {
    public function adminUserLogin(App $app): array {
        $token = $_SESSION['csrf_token'] ?? null;

        if (!is_string($token) || $token === '') {
            $token = bin2hex(random_bytes(32));
            $_SESSION['csrf_token'] = $token;
        }

        return $app->page('admin/user/login', $app->helper->payload(
            status: 200,
            message: '',
            title: '',
            additional: [
                'site' => ['page_title' => 'Login'],
                'files' => [
                    'js' => ['admin/js/user/login.js']
                ],
                'csrf_token' => $token
            ]
        ));
    }

    public function adminUserLogout(App $app): array {
        $token = $_SESSION['csrf_token'] ?? null;

        if (!is_string($token) || $token === '') {
            $token = bin2hex(random_bytes(32));
            $_SESSION['csrf_token'] = $token;
        }

        return $app->page('admin/user/logout', $app->helper->payload(
            status: 200,
            message: '',
            title: '',
            additional: [
                'site' => ['page_title' => 'Log Out'],
                'files' => [
                    'js' => ['admin/js/user/logout.js']
                ],
                'csrf_token' => $token
            ]
        ));
    }

    public function adminAuditLogIndex(App $app): array {
        return $app->page('admin/audit-log/index', $app->helper->payload(
            status: 200,
            message: '',
            title: '',
            additional: [
                'site' => ['page_title' => 'Audit Log'],
                'user' => $_SESSION['user'],
                'files' => [
                    'js' => ['admin/js/audit-log/filter.js']
                ]
            ]
        ));
    }

    public function adminUserManagementIndex(App $app): array {
        $token = $_SESSION['csrf_token'] ?? null;

        if (!is_string($token) || $token === '') {
            $token = bin2hex(random_bytes(32));
            $_SESSION['csrf_token'] = $token;
        }

        return $app->page('admin/user-management/index', $app->helper->payload(
            status: 200,
            message: '',
            title: '',
            additional : [
                'site' => ['page_title' => 'User Management'],
                'user' => $_SESSION['user'],
                'files' => [
                    'js' => ['admin/js/user-management/filter.js']
                ],
                'csrf_token' => $token
            ]
        ));
    }

    public function adminUserManagementCreate(App $app): array {
        $token = $_SESSION['csrf_token'] ?? null;

        if (!is_string($token) || $token === '') {
            $token = bin2hex(random_bytes(32));
            $_SESSION['csrf_token'] = $token;
        }

        return $app->page('admin/user-management/create', $app->helper->payload(
            status: 200,
            message: '',
            title: '',
            additional: [
                'site' => ['page_title' => 'Create User'],
                'user' => $_SESSION['user'],
                'files' => [
                    'js' => ['admin/js/user-management/create.js']
                ],
                'csrf_token' => $token
            ]
        ));
    }



    public function adminDashboard(App $app): array {
        return $app->page('admin/dashboard', $app->helper->payload(
            status: 200,
            message: '',
            title: '',
            additional: [
                'site' => ['page_title' => 'Dashboard'],
                'user' => $_SESSION['user']
            ]
        ));
    }
}
