<?php
declare(strict_types=1);

namespace Controllers;

use Core\App;

final class PageController {
    public function adminLogin(App $app): array {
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

    public function adminLogout(App $app): array {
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

    public function adminPostFilter(App $app): array {
        return $app->page('admin/post/index', $app->helper->payload(
            status: 200,
            message: '',
            title: '',
            additional: [
                'site' => ['page_title' => 'Post'],
                'user' => $_SESSION['user']
            ]
        ));
    }

    public function adminPostCreate(App $app): array {
        return $app->page('admin/post/create', $app->helper->payload(
            status: 200,
            message: '',
            title: '',
            additional: [
                'site' => ['page_title' => 'Create Post'],
                'files' => [
                    'css' => ['admin/quill/quill.snow.css'],
                    'js' => ['admin/js/post/create.js']
                ],
                'user' => $_SESSION['user']
            ]
        ));
    }
}
