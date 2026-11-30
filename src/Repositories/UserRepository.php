<?php
declare(strict_types=1);

namespace Repositories;

use PDO;

final class UserRepository {
    public function __construct(
        private readonly PDO $connection
    ) {}

    public function updateLastLoggedIn(int $id): void {
        $query = "UPDATE users
            SET last_logged_in = CURRENT_TIMESTAMP
            WHERE id = ?";
        $statement = $this->connection->prepare($query);
        $statement->execute([$id]);
    }

    public function filterItems(string $search, string $filter, string $sort, int $page): array {
        $orderBy = match ($sort) {
            'added_asc' => "created_at ASC, id ASC",
            'added_desc' => "created_at DESC, id ASC",
            'username_asc' => "username ASC, id ASC",
            'username_desc' => "username DESC, id ASC"
        };

        $query = "SELECT * FROM users
            WHERE (username LIKE ? OR email LIKE ?)
                AND (? = 'all' OR ROLE = ?)
                ORDER BY $orderBy
                LIMIT 10 OFFSET ?";

        $pattern = "%" . $search . "%";
        $offset = ($page - 1) * 10;

        $statement = $this->connection->prepare($query);
        $statement->bindValue(1, $pattern, PDO::PARAM_STR);
        $statement->bindValue(2, $pattern, PDO::PARAM_STR);
        $statement->bindValue(3, $filter, PDO::PARAM_STR);
        $statement->bindValue(4, $filter, PDO::PARAM_STR);
        $statement->bindValue(5, $offset, PDO::PARAM_STR);
        $statement->execute();

        return $statement->fetchAll();
    }

    public function countFilteredItems(string $search, string $filter): int {
        $query = "SELECT COUNT(*) FROM users
            WHERE (username LIKE ? OR email LIKE ?)
            AND (? = 'all' OR role = ?)";

        $pattern = "%" . $search . "%";

        $statement = $this->connection->prepare($query);
        $statement->execute([$pattern, $pattern, $filter, $filter]);

        return (int) $statement->fetchColumn();
    }

    public function getItemByUsername(string $username): array|false {
        $query = "SELECT * FROM users
            WHERE username = ?
            AND active = 1
            LIMIT 1";
        $statement = $this->connection->prepare($query);
        $statement->execute([$username]);

        return $statement->fetch();
    }

    public function getItemByEmail(string $email): array|false {
        $query = "SELECT * FROM users
            WHERE email = ?
            AND active = 1
            LIMIT 1";
        $statement = $this->connection->prepare($query);
        $statement->execute([$email]);

        return $statement->fetch();
    }
}
