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
}
