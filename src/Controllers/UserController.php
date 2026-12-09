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
        $service = new UserService(
            repository: new UserRepository(connection: $connection),
            connection: $connection,
            helper: $app->helper
        );

        return $app->json($service->login(username: $username, password: $password));
    }

    public function logout(App $app): array {
        $connection = $app->connection();
        $service = new UserService(
            repository: new UserRepository(connection: $connection),
            connection: $connection,
            helper: $app->helper
        );

        return $app->json($service->logout());
    }
}
