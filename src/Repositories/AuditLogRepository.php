<?php
declare(strict_types=1);

namespace Repositories;

use PDO;

final class AuditLogRepository {
    public function __construct(
        private readonly PDO $connection
    ) {}

    public function insert(string $action, string $description, string $entityType, int $entityId, int $actorId): void {
        $query = "INSERT INTO audit_logs (action, description, entity_type, entity_id, actor_id)
            VALUES (?,?,?,?,?)";
        $statement = $this->connection->prepare($query);
        $statement->execute([$action, $description, $entityType, $entityId, $actorId]);
    }

    public function fetchUniqueActions(): array {
        $query = "SELECT DISTINCT action FROM audit_logs
            ORDER BY action ASC";
        $statement = $this->connection->query($query);

        return $statement->fetchAll(PDO::FETCH_COLUMN);
    }

    public function filterItems(string $search, string $filter, string $sort, string $from, string $to): array {
        $query = "SELECT a.*, u.username AS actor_username
            FROM audit_logs AS a
            LEFT JOIN users AS u ON u.id = a.actor_id";

        $pattern = "%" . $search . "%";
        $conditions = ["(a.action LIKE ? OR a.description LIKE ? OR u.username LIKE ?)"];
        $parameters = [$pattern, $pattern, $pattern];

        if ($filter !== 'all') {
            $conditions[] = "a.action = ?";
            $parameters[] = $filter;
        }

        if ($from !== '') {
            $conditions[] = "a.created_at >= ?";
            $parameters[] = $from . " 00:00:00";
        }

        if ($to !== '') {
            $conditions[] = "a.created_at < DATE_ADD(?, INTERVAL 1 DAY)";
            $parameters[] = $to . " 00:00:00";
        }

        $orderBy = match ($sort) {
            'added_asc' => 'a.created_at ASC, a.id ASC',
            'added_desc' => 'a.created_at DESC, a.id ASC',
        };

        $query .= " WHERE " . implode(" AND ", $conditions);
        $query .= " ORDER BY " . $orderBy;

        $statement = $this->connection->prepare($query);
        $statement->execute($parameters);

        return $statement->fetchAll();
    }
}
