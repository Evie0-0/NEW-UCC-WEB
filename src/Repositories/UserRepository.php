<?php
declare(strict_types=1);

namespace Repositories;

use PDO;

final class UserRepository {
    public const PAGE_SIZE = 10;

    public function __construct(
        private readonly PDO $connection
    ) {}

    public function getSessionVersionById(int $id): array|false {
        $query = 'SELECT active, session_version
            FROM users
            WHERE id = ?';
        $statement = $this->connection->prepare($query);
        $statement->execute([$id]);

        return $statement->fetch();
    }

    public function getActiveByUsername(string $username): array|false {
        $query = 'SELECT * FROM users
            WHERE username = ?
            AND active = 1';
        $statement = $this->connection->prepare($query);
        $statement->execute([$username]);

        return $statement->fetch();
    }

    public function updateLastLoggedIn(int $id): void {
        $query = 'UPDATE users
            SET last_logged_in = CURRENT_TIMESTAMP
            WHERE id = ?';
        $statement = $this->connection->prepare($query);
        $statement->execute([$id]);
    }

    public function filterItems(string $search, string $role, string $status, string $sort, int $page): array {
        [$query, $parameters] = $this->filteredItems($search, $role, $status);

        $orderBy = match ($sort) {
            'added_asc' => 'created_at ASC, id ASC',
            'added_desc' => 'created_at DESC, id ASC',
            'username_asc' => 'username ASC, id ASC',
            'username_desc' => 'username DESC, id ASC'
        };

        $statement = $this->connection->prepare(
            "SELECT id, username, email, role, last_logged_in, active
            $query
            ORDER BY $orderBy
            LIMIT ? OFFSET ?"
        );

        foreach ($parameters as $index => $value) {
            $statement->bindValue($index + 1, $value, PDO::PARAM_STR);
        }

        $statement->bindValue(count($parameters) + 1, self::PAGE_SIZE, PDO::PARAM_INT);
        $statement->bindValue(count($parameters) + 2, ($page - 1) * self::PAGE_SIZE, PDO::PARAM_INT);
        $statement->execute();

        return $statement->fetchAll();
    }

    public function countFilteredItems(string $search, string $role, string $status): int {
        [$query, $parameters] = $this->filteredItems($search, $role, $status);

        $statement = $this->connection->prepare("SELECT COUNT(*) $query");
        $statement->execute($parameters);

        return (int) $statement->fetchColumn();
    }

    private function filteredItems(string $search, string $role, string $status): array {
        $pattern = '%' . $search . '%';
        $conditions = ['(username LIKE ? OR email LIKE ?)'];
        $parameters = [$pattern, $pattern];

        if ($role !== 'all') {
            $conditions[] = 'role = ?';
            $parameters[] = $role;
        }

        if ($status !== 'all') {
            $conditions[] = 'active = ?';
            $parameters[] = $status === 'active' ? '1' : '0';
        }

        $query = 'FROM users
            WHERE ' . implode(' AND ', $conditions);

        return [$query, $parameters];
    }

    public function getItemById(int $id, bool $forUpdate = false): array|false {
        $query = 'SELECT id, username, email, role, last_logged_in, active
            FROM users
            WHERE id = ?';

        if ($forUpdate) {
            $query .= ' FOR UPDATE';
        }

        $statement = $this->connection->prepare($query);
        $statement->execute([$id]);

        return $statement->fetch();
    }

    public function updateActive(int $id, bool $active): void {
        $query = 'UPDATE users
            SET active = ?, session_version = session_version + ?
            WHERE id = ?';

        $statement = $this->connection->prepare($query);
        $statement->execute([$active ? 1 : 0, $active ? 0 : 1, $id]);
    }
}
