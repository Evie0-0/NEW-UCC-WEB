<?php
declare(strict_types=1);

namespace Services;

use Helpers\Helper;
use PDO;
use Repositories\AuditLogRepository;
use Repositories\UserRepository;
use RuntimeException;
use Throwable;

final class UserService {
    private const ROLE_KEYS = ['all', 'admin', 'superadmin'];
    private const STATUS_KEYS = ['all', 'active', 'inactive'];
    private const SORT_KEYS = ['added_asc', 'added_desc', 'username_asc', 'username_desc'];

    public function __construct(
        private readonly UserRepository $repository,
        private readonly PDO $connection,
        private readonly Helper $helper
    ) {}

    public function login(string $username, string $password): array {
        $storedUser = $this->repository->getActiveByUsername(username: $username);

        if ($storedUser === false || !password_verify($password, $storedUser['password'])) {
            return $this->helper->responsePayload(
                status: 404,
                message: 'Invalid username or password.',
                title: 'Login Failed',
                additional: ['redo_password' => true]
            );
        }

        if (!session_regenerate_id(true)) {
            throw new RuntimeException('Failed to regenerate the session ID.');
        }

        $userId = (int) $storedUser['id'];

        $auditLogService = new AuditLogService(
            repository: new AuditLogRepository(connection: $this->connection),
            helper: $this->helper
        );

        $this->connection->beginTransaction();

        try {
            $this->repository->updateLastLoggedIn(id: $userId);

            $auditLogService->record(
                action: 'login',
                description: 'User logged in.',
                entityType: 'user',
                entityId: $userId,
                actorId: $userId
            );

            $this->connection->commit();
        } catch (Throwable $e) {
            if ($this->connection->inTransaction()) {
                $this->connection->rollBack();
            }

            throw $e;
        }

        $_SESSION['user'] = [
            'id' => $userId,
            'username' => $storedUser['username'],
            'email' => $storedUser['email'],
            'role' => $storedUser['role'],
            'session_version' => (int) $storedUser['session_version']
        ];

        if (!session_write_close()) {
            throw new RuntimeException('Failed to save the login session.');
        }

        return $this->helper->responsePayload(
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

        $auditLogService = new AuditLogService(
            repository: new AuditLogRepository(connection: $this->connection),
            helper: $this->helper
        );

        try {
            $auditLogService->record(
                action: 'logout',
                description: 'User logged out.',
                entityType: 'user',
                entityId: $userId,
                actorId: $userId
            );
        } catch (Throwable $e) {
            $this->helper->errorLog($e);
        }

        return $this->helper->responsePayload(
            status: 200,
            message: 'You have been logged out.',
            title: 'Logged Out',
            additional: ['redirect' => '/admin/user/login']
        );
    }
}
