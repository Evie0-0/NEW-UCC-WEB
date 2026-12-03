<?php
declare(strict_types=1);

namespace Controllers;

use Core\App;
use Repositories\AuditLogRepository;
use Repositories\UserRepository;
use Services\AuditLogService;
use Services\UserService;
use stdClass;

final class UserController {
    public function login(App $app): array {
        $bodyJson = $_POST['body'] ?? null;
        $body = is_string($bodyJson) ? json_decode($bodyJson) : null;

        if (!($body instanceof stdClass)) {
            return $app->json($app->helper->responsePayload(
              status: 422,
              message: 'Submit the login details as a valid JSON object.',
              title: 'Invalid Login Details'
            ));
        }

        $username = $body->username ?? null;

        if (!is_string($username)) {
            return $app->json($app->helper->responsePayload(
                status: 422,
                message: 'Username must be a text.',
                title: 'Invalid Username'
            ));
        }

        $username = trim($username);

        if ($username === '') {
            return $app->json($app->helper->responsePayload(
                status: 422,
                message: 'Username cannot be empty.',
                title: 'Invalid Username'
            ));
        }

        if (mb_strlen($username, 'UTF-8') > 50) {
            return $app->json($app->helper->responsePayload(
                status: 422,
                message: 'Username cannot exceed 50 characters.',
                title: 'Invalid Username'
            ));
        }

        $password = $body->password ?? null;

        if (!is_string($password)) {
            return $app->json($app->helper->responsePayload(
                status: 422,
                message: 'Password must be a text.',
                title: 'Invalid Password'
            ));
        }

        if ($password === '') {
            return $app->json($app->helper->responsePayload(
                status: 422,
                message: 'Password cannot be empty.',
                title: 'Invalid Password'
            ));
        }

        $connection = $app->connection();
        $auditLogService = new AuditLogService(new AuditLogRepository($connection), $app->helper);
        $service = new UserService(new UserRepository($connection), $auditLogService, $connection, $app->helper);

        return $app->json($service->login(username: $username, password: $password));
    }

    public function logout(App $app): array {
        $connection = $app->connection();
        $auditLogService = new AuditLogService(new AuditLogRepository($connection), $app->helper);
        $service = new UserService(new UserRepository($connection), $auditLogService, $connection, $app->helper);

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
        $role = $_GET['role'] ?? 'all';

        if (!is_string($role)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Role must be a text.',
                title: 'Invalid Role'
            ));
        }

        $status = $_GET['status'] ?? 'all';

        if (!is_string($status)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Status must be a text.',
                title: 'Invalid Status'
            ));
        }

        $sort = $_GET['sort'] ?? 'added_desc';

        if (!is_string($sort)) {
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
                message: 'Page number must be a whole number 1 or higher.',
                title: 'Invalid Page Number'
            ));
        }

        $pdo = $app->db();
        $auditLogService = new AuditLogService(new AuditLogRepository($pdo), $app->helper);
        $service = new UserService(new UserRepository($pdo), $auditLogService, $pdo, $app->helper);

        return $app->json($service->filter(
            search: $search,
            role: $role,
            status: $status,
            sort: $sort,
            page: $page
        ));
    }

    public function preview(App $app): array {
        $idInput = $_GET['id'] ?? '';
        $id = is_string($idInput) ? $app->helper->filterInt($idInput, 1) : false;

        if ($id === false) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'User ID must be a whole number of 1 or higher.',
                title: 'Invalid User ID'
            ));
        }

        $pdo = $app->db();
        $auditLogService = new AuditLogService(new AuditLogRepository($pdo), $app->helper);
        $service = new UserService(new UserRepository($pdo), $auditLogService, $pdo, $app->helper);

        return $app->json($service->preview($id));
    }

    public function changeStatus(App $app): array {
        $idInput = $_POST['id'] ?? '';
        $id = is_string($idInput) ? $app->helper->filterInt($idInput, 1) : false;

        if ($id === false) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'User ID must be a whole number of 1 or higher.',
                title: 'Invalid User ID'
            ));
        }

        $status = $_POST['status'] ?? '';

        if (!is_string($status)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Status must be a text.',
                title: 'Invalid Status'
            ));
        }

        $pdo = $app->db();
        $auditLogService = new AuditLogService(new AuditLogRepository($pdo), $app->helper);
        $service = new UserService(new UserRepository($pdo), $auditLogService, $pdo, $app->helper);

        return $app->json($service->changeStatus(
            id: $id,
            status: $status,
        ));
    }
}
