<?php
declare(strict_types=1);

namespace Controllers;

use Core\App;
use Repositories\AuditLogRepository;
use Repositories\UserRepository;
use Services\AuditLogService;
use Services\UserService;

final class UserController {
    public function login(App $app): array {
        $username = $_POST['username'] ?? null;
        $password = $_POST['password'] ?? null;

        if (!is_string($username) || !is_string($password)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Username or password must be a text.',
                title: 'Invalid Login Details'
            ));
        }

        $username = trim($username);

        if ($username === '') {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Username cannot be empty.',
                title: 'Invalid Username'
            ));
        }

        if (mb_strlen($username, 'UTF-8') > 50) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Username cannot exceed 50 characters.',
                title: 'Invalid Username'
            ));
        }

        if ($password === '') {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Password cannot be empty.',
                title: 'Invalid Password'
            ));
        }

        $pdo = $app->db();
        $auditLogService = new AuditLogService(new AuditLogRepository($pdo), $app->helper);
        $service = new UserService(new UserRepository($pdo), $auditLogService, $pdo, $app->helper);

        return $app->json($service->login(
            username: $username,
            password: $password
        ));
    }

    public function logout(App $app): array {
        $pdo = $app->db();
        $auditLogService = new AuditLogService(new AuditLogRepository($pdo), $app->helper);
        $service = new UserService(new UserRepository($pdo), $auditLogService, $pdo, $app->helper);

        return $app->json($service->logout());
    }

    public function filter(App $app): array {
        $search = $_GET['q'] ?? '';

        if (!is_string($search)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Search query must be a text.',
                title: 'Invalid Search Query'
            ));
        }

        $search = trim($search);
        $filter = $_GET['filter'] ?? 'all';

        if (!is_string($filter)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Filter must be a text.',
                title: 'Invalid Filter'
            ));
        }

        $sort = $_GET['sort'] ?? 'added_desc';

        if (!is_string(($sort))) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Sort must be a text.',
                title: 'Invalid Sort'
            ));
        }

        $pageInput = $_GET['page'] ?? '1';
        $page = is_string($pageInput) ? $app->helper->filterInt($pageInput, 1) : false;

        if ($page === false) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Page number must be 1 or higher.',
                title: 'Invalid Page Number'
            ));
        }

        $pdo = $app->db();
        $auditLogService = new AuditLogService(new AuditLogRepository($pdo), $app->helper);
        $service = new UserService(new UserRepository($pdo), $auditLogService, $pdo, $app->helper);

        return $app->json($service->filter(
            search: $search,
            filter: $filter,
            sort: $sort,
            page: $page
        ));
    }

    public function create(App $app): array {
        $username = $_GET['username'] ?? '';

        if (!is_string($username)) {
            $app->json($app->helper->payload(
                status: 422,
                message: 'Username must be a text.',
                title: 'Invalid Username'
            ));
        }

        $username = trim($username);

        if (mb_strlen($username, 'UTF-8') < 3) {
            $app->json($app->helper->payload(
                status: 422,
                message: 'Username must be at least 3 characters.',
                title: 'Invalid Username'
            ));
        }

        if (mb_strlen($username, 'UTF-8') > 50) {
            $app->json($app->helper->payload(
                status: 422,
                message: 'Usename can be no more than 50 characters.',
                title: 'Invalid Username'
            ));
        }

        $password = $_GET['password'] ?? '';

        if (!is_string($password)) {
            $app->json($app->helper->payload(
                status: 422,
                message: 'Password must be a text.',
                title: 'Invalid Password'
            ));
        }

        if (mb_strlen($password, 'UTF-8') < 8) {
            $app->json($app->helper->payload(
                status: 422,
                message: 'Password must be at least 8 characters.',
                title: 'Invalid Password'
            ));
        }

        if (strlen($password) > 72) {
            $app->json($app->helper->payload(
                status: 422,
                message: 'Password can be no more than 72 bytes.',
                title: 'Invalid Password'
            ));
        }

        $email = $_GET['email'] ?? '';

        if (!is_string($email)) {
            $app->json($app->helper->payload(
                status: 422,
                message: 'Email address must be a text.',
                title: 'Invalid Email Address'
            ));
        }

        $email = trim($email);

        if (strlen($email) > 200) {
            $app->json($app->helper->payload(
                status: 422,
                message: 'Email address can be no more than 200 characters.',
                title: 'Invalid Email Address'
            ));
        }

        if (filter_var($email, FILTER_VALIDATE_EMAIL) === false) {
            $app->json($app->helper->payload(
                status: 422,
                message: 'Enter a valid email address.',
                title: 'Invalid Email Address'
            ));
        }

    }
}
