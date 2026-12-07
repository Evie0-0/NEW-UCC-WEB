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

    public function filter(string $search, string $role, string $status, string $sort, int $page): array {
        if (!in_array($role, self::ROLE_KEYS, true)) {
            return $this->helper->payload(
                status: 422,
                message: 'Role is not a valid selection.',
                title: 'Invalid Role'
            );
        }

        if (!in_array($status, self::STATUS_KEYS, true)) {
            return $this->helper->payload(
                status: 422,
                message: 'Status is not a valid selection.',
                title: 'Invalid Status'
            );
        }

        if (!in_array($sort, self::SORT_KEYS, true)) {
            return $this->helper->payload(
                status: 422,
                message: 'Sort is not a valid selection.',
                title: 'Invalid Sort'
            );
        }

        if ($page < 1) {
            return $this->helper->payload(
                status: 422,
                message: 'Page number must be 1 or higher.',
                title: 'Invalid Page Number'
            );
        }

        $total = $this->repository->countFilteredItems($search, $role, $status);
        $maxPage = max(1, (int) ceil($total / UserRepository::PAGE_SIZE));
        $currentPage = min($page, $maxPage);

        $storedUsers = $this->repository->filterItems(
            search: $search,
            role: $role,
            status: $status,
            sort: $sort,
            page: $currentPage
        );

        return $this->helper->payload(
            status: 200,
            message: 'Users loaded.',
            title: 'Users',
            data: $storedUsers,
            additional: [
                'current_page' => $currentPage,
                'total_items' => $total,
                'min_page' => 1,
                'max_page' => $maxPage
            ]
        );
    }

    public function preview(int $id): array {
        $storedUser = $this->repository->getItemById(id: $id);

        if ($storedUser === false) {
            return $this->helper->payload(
                status: 404,
                message: 'The selected user could not be found.',
                title: 'User Not Found'
            );
        }

        return $this->helper->payload(
            status: 200,
            message: 'User details loaded.',
            title: 'User Details',
            data: $storedUser
        );
    }

    public function changeStatus(int $id, string $status): array {
        if (!in_array($status, ['active', 'inactive'], true)) {
            return $this->helper->payload(
                status: 422,
                message: 'Status is not a valid selection.',
                title: 'Invalid Status'
            );
        }

        $active = $status === 'active';
        $userId = (int) $_SESSION['user']['id'];

        $this->connection->beginTransaction();

        try {
            $storedUser = $this->repository->getItemById(id: $id, forUpdate: true);

            if ($storedUser === false) {
                $this->connection->rollBack();

                return $this->helper->payload(
                    status: 404,
                    message: 'Current user could not be found.',
                    title: 'User Not Found'
                );
            }

            if (((int) $storedUser['active'] === 1) !== $active) {
                $this->repository->updateActive(id: $id, active: $active);

                $this->auditLogService->record(
                    action: $active ? 'Activate' : 'Deactivate',
                    description: $active ? 'User was activated.' : 'User was deactivated.',
                    entityType: 'User',
                    entityId: $id,
                    actorId: $userId
                );
            }

            $this->connection->commit();
        } catch (Throwable $e) {
            if ($this->connection->inTransaction()) {
                $this->connection->rollBack();
            }

            throw $e;
        }

        return $this->helper->payload(
            status: 200,
            message: $active ? 'The user is now active.' : 'The user is now inactive.',
            title: 'User Status Updated'
        );
    }
}
