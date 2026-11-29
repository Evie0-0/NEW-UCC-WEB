<?php
declare(strict_types=1);

namespace Services;

use Helpers\Helper;
use PDO;
use Repositories\UserRepository;
use RuntimeException;
use Throwable;

final class UserService {
    public function __construct(
        private readonly UserRepository $repository,
        private readonly AuditLogService $auditLog,
        private readonly PDO $connection,
        private readonly Helper $helper
    ) {}

    public function authenticate(string $username, string $password): array {
        $user = $this->repository->getItemByUsername($username);

        if ($user === false || !password_verify($password, $user['password'])) {
            return $this->helper->payload(
                status: 404,
                message: 'Invalid username or password.',
                title: 'Login Failed',
                additional: ['redo_password' => true]
            );
        }

        if (!session_regenerate_id(true)) {
            throw new RuntimeException('Failed to regenerate the session ID.');
        }

        $userId = (int) $user['id'];

        $_SESSION['user'] = [
            'id' => $userId,
            'username' => $user['username'],
            'role' => $user['role']
        ];

        if (!session_write_close()) {
            throw new RuntimeException('Failed to save the login session.');
        }

        $this->connection->beginTransaction();

        try {
            $this->repository->updateLastLoggedIn($userId);

            $this->auditLog->record(
                action: 'Login',
                description: 'User logged in.',
                entityType: 'User',
                entityId: $userId,
                actorUserId: $userId
            );

            $this->connection->commit();
        } catch (Throwable $e) {
            if ($this->connection->inTransaction()) {
                $this->connection->rollBack();
            }

            throw $e;
        }

        return $this->helper->payload(
            status: 200,
            message: 'You are now logged in.',
            title: 'Logged In Successfully',
            additional: ['redirect' => '/admin/']
        );
    }

    public function logout(): array {
        $userId = $_SESSION['user']['id'] ?? null;

        $cookie = session_get_cookie_params();

        if (!session_destroy()) {
            throw new RuntimeException('Failed to end the session.');
        }

        $_SESSION = [];

        setcookie(session_name(), '', [
            'expires' => time() - 3600,
            'path' => $cookie['path'],
            'domain' => $cookie['domain'],
            'secure' => $cookie['secure'],
            'httponly' => $cookie['httponly'],
            'samesite' => $cookie['samesite']
        ]);

        $this->auditLog->record(
            action: 'Logout',
            description: 'User logged out.',
            entityType: 'User',
            entityId: $userId,
            actorUserId: $userId
        );

        return $this->helper->payload(
            status: 200,
            message: 'You have been logged out.',
            title: 'Logged Out',
            additional: ['redirect' => '/admin/login']
        );
    }
}
