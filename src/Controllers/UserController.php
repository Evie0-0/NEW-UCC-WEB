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
                message: 'Enter your username or password as text.',
                title: 'Invalid Login Details'
            ));
        }

        $username = trim($username);

        if ($username === '' || $password === '') {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Enter your username or password.',
                title: 'Missing Login Details'
            ));
        }

        $pdo = $app->db();

        $auditLog = new AuditLogService(new AuditLogRepository($pdo), $app->helper);
        $users = new UserService(new UserRepository($pdo), $auditLog, $pdo, $app->helper);

        return $app->json($users->authenticate($username, $password));
    }

    public function logout(App $app): array {
        $pdo = $app->db();

        $auditLog = new AuditLogService(new AuditLogRepository($pdo), $app->helper);
        $users = new UserService(new UserRepository($pdo), $auditLog, $pdo, $app->helper);

        return $app->json($users->logout());
    }
}
