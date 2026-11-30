<?php
declare(strict_types=1);

namespace Repositories;

use PDO;

final class CategoryRepository {
    public function __construct(
        private readonly PDO $connection
    ) {}

    public function fetchItemsByEntityType(string $entityType): array {
        $query = "SELECT * FROM categories
            WHERE entity_type = ?
            AND active = 1
            ORDER BY name ASC, id ASC";
        $statement = $this->connection->prepare($query);
        $statement->execute([$entityType]);

        return $statement->fetchAll();
    }
}
