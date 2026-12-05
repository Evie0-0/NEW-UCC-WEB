<?php
declare(strict_types=1);

namespace Controllers;

use Core\App;

final class PageController {
    public function adminUserLogin(App $app): array {
        return $app->page('admin/user/login', $app->helper->responsePayload(
            status: 200,
            message: '',
            title: '',
            additional: [
                'site' => ['page_title' => 'Login'],
                'files' => ['js' => ['admin/js/user/login.js']],
                'csrf_token' => $this->getCsrfToken()
            ]
        ));
    }

    public function adminDashboard(App $app): array {
        return $app->page('admin/dashboard', $app->helper->responsePayload(
            status: 200,
            message: '',
            title: '',
            additional: [
                'site' => ['page_title' => 'Dashboard'],
                'user' => $this->getUserInformation()
            ]
        ));
    }

    public function adminSettings(App $app): array {
        return $app->page('admin/settings', $app->helper->responsePayload(
            status: 200,
            message: '',
            title: '',
            additional: [
                'site' => ['page_title' => 'Settings'],
                'user' => $this->getUserInformation(),
                'csrf_token' => $this->getCsrfToken()
            ]
        ));
    }

    public function adminUserLogout(App $app): array {
        return $app->page('admin/user/logout', $app->helper->responsePayload(
            status: 200,
            message: '',
            title: '',
            additional: [
                'site' => ['page_title' => 'Log Out'],
                'files' => ['js' => ['admin/js/user/logout.js']],
                'csrf_token' => $this->getCsrfToken()
            ]
        ));
    }

    public function adminAuditLogIndex(App $app): array {
        return $app->page('admin/audit-log/index', $app->helper->responsePayload(
            status: 200,
            message: '',
            title: '',
            additional: [
                'site' => ['page_title' => 'Audit Log'],
                'files' => ['js' => ['admin/js/audit-log/index.js']],
                'user' => $this->getUserInformation()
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


    private function getUserInformation(): array {
        return $_SESSION['user'] ?? [];
    }

    private function getCsrfToken(): string {
        $token = $_SESSION['csrf_token'] ?? null;

        if (!is_string($token) || $token === '') {
            $token = bin2hex(random_bytes(32));
            $_SESSION['csrf_token'] = $token;
        }

        return $token;
    }
}
