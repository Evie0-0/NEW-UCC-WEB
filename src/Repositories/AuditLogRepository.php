<?php
declare(strict_types=1);

namespace Repositories;

use PDO;

final class AuditLogRepository {
    public const PAGE_SIZE = 10;

    public function __construct(
        private readonly PDO $connection
    ) {}

    public function insert(string $action, string $description, string $entityType, int $entityId, int $actorId): void {
        $query = 'INSERT INTO audit_logs (action, description, entity_type, entity_id, actor_id)
            VALUES (?,?,?,?,?)';
        $statement = $this->connection->prepare($query);
        $statement->execute([$action, $description, $entityType, $entityId, $actorId]);
    }

    public function getDistinctActions(): array {
        $query = 'SELECT DISTINCT action FROM audit_logs
            ORDER BY action ASC, id ASC';
        $statement = $this->connection->query($query);

        return $statement->fetchAll(PDO::FETCH_COLUMN);
    }

    public function getDateRange(): array {
        $query = 'SELECT DATE(MIN(created_at)) AS min_date, DATE(MAX(created_at)) AS max_date
            FROM audit_logs';
        $statement = $this->connection->query($query);

        return $statement->fetch();
    }

    public function filterEntries(string $search, string $action, string $sort, string $startDate, string $endDate,
        int $page): array {
        [$query, $parameters] = $this->buildEntryFilter($search, $action, $startDate, $endDate);

        $orderBy = match ($sort) {
            'added_asc' => 'a.created_at ASC, a.id ASC',
            'added_desc' => 'a.created_at DESC, a.id ASC',
            'action_asc' => 'a.action ASC, a.id ASC',
            'action_desc' => 'a.action DESC, a.id ASC'
        };

        $statement = $this->connection->prepare(
            "SELECT a.*, u.username AS actor_username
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

    public function countFilteredEntries(string $search, string $action, string $startDate, string $endDate): int {
        [$query, $parameters] = $this->buildEntryFilter($search, $action, $startDate, $endDate);

        $statement = $this->connection->prepare("SELECT COUNT(*) $query");
        $statement->execute($parameters);

        return (int) $statement->fetchColumn();
    }

    private function buildEntryFilter(string $search, string $action, string $startDate, string $endDate): array {
        $pattern = '%' . $search . '%';
        $conditions = ['(a.action LIKE ? OR a.description LIKE ? OR u.username LIKE ?)'];
        $parameters = [$pattern, $pattern, $pattern];

        if ($action !== 'all') {
            $conditions[] = 'a.action = ?';
            $parameters[] = $action;
        }

        if ($startDate !== '') {
            $conditions[] = 'a.created_at >= ?';
            $parameters[] = $startDate . ' 00:00:00';
        }

        if ($endDate !== '') {
            $conditions[] = 'a.created_at < DATE_ADD(?, INTERVAL 1 DAY)';
            $parameters[] = $endDate . ' 00:00:00';
        }

        $query = 'FROM audit_logs AS a
            LEFT JOIN users AS u ON u.id = a.actor_id
            WHERE ' . implode(' AND ', $conditions);

        return [$query, $parameters];
    }

    public function countEntries(): int {
        $query = 'SELECT COUNT(*)
            FROM audit_logs';
        $statement = $this->connection->query($query);

        return (int) $statement->fetchColumn();
    }

    public function getEntryById(int $id): array|false {
        $query = 'SELECT a.*, u.username AS actor_username
            FROM audit_logs AS a
            LEFT JOIN users AS u ON u.id = a.actor_id
            WHERE a.id = ?';

        $statement = $this->connection->prepare($query);
        $statement->execute([$id]);

        return $statement->fetch();
    }
}
