<?php
declare(strict_types=1);

namespace Services;

use Core\App;
use Helpers\Helper;
use PDO;
use Repositories\UserRepository;
use RuntimeException;
use Throwable;

final class UserService {
    private const FILTER_KEYS = ['all', 'admin', 'superadmin'];
    private const SORT_KEY = ['added_asc', 'added_desc', 'username_asc', 'username_desc'];

    public function __construct(
        private readonly UserRepository $repository,
        private readonly AuditLogService $auditLog,
        private readonly PDO $connection,
        private readonly Helper $helper
    ) {}

    public function login(string $username, string $password): array {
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

        $this->connection->beginTransaction();

        try {
            $this->repository->updateLastLoggedIn($userId);

            $this->auditLog->record(
                action: 'Login',
                description: 'User logged in.',
                entityType: 'User',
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
            'username' => $user['username'],
            'role' => $user['role']
        ];

        if (!session_write_close()) {
            throw new RuntimeException('Failed to save the login session.');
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

        try {
            $this->auditLog->record(
                action: 'Logout',
                description: 'User logged out.',
                entityType: 'User',
                entityId: $userId,
                actorId: $userId
            );
        } catch (Throwable $e) {
            $this->helper->errorLog($e);
        }

        return $this->helper->payload(
            status: 200,
            message: 'You have been logged out.',
            title: 'Logged Out',
            additional: ['redirect' => '/admin/login']
        );
    }

    public function filter(string $search, string $filter, string $sort, int $page): array {
        if (!in_array($filter, self::FILTER_KEYS, true)) {
            return $this->helper->payload(
                status: 422,
                message: 'Filter is not a valid selection.',
                title: 'Invalid Filter'
            );
        }

        if (!in_array($sort, self::SORT_KEY, true)) {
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

        $total = $this->repository->countFilteredItems($search, $filter);
        $maxPage = max(1, (int) ceil($total / 10));
        $currentPage = min($page, $maxPage);

        $users = $this->repository->filterItems(
            search: $search,
            filter: $filter,
            sort: $sort,
            page: $currentPage
        );

        return $this->helper->payload(
            status: 200,
            message: 'Users loaded.',
            title: 'Users',
            data: [
                'items' => $users,
                'current_page' => $currentPage,
                'min_page' => 1,
                'max_page' => $maxPage
            ]
        );
    }

    public function create(string $username, string $password, string $email): array {
        if ($this->repository->getItemByUsername($username) !== false) {
            return $this->helper->payload(
                status: 422,
                message: 'Username already exists.',
                title: 'Invalid Usernaem'
            );
        }

        if ($this->repository->getItemByEmail($email) !== false) {
            return $this->helper->payload(
                status: 422,
                message: 'Email address already exists.',
                title: 'Invalid Email Address'
            );
        }

        $code = (string)
    }
}
