<?php
declare(strict_types=1);

namespace Services;

use Helpers\Helper;
use InvalidArgumentException;
use PDO;
use Repositories\AuditLogRepository;

final class AuditLogService {
    private const SORT_KEYS = ['added_asc', 'added_desc'];

    public function __construct(
        private readonly AuditLogRepository $repository,
        private readonly Helper $helper
    ) {}

    public function record(string $action, string $description, string $entityType, int $entityId, int $actorId): void {
        $action = trim($action);

        if ($action === '') {
            throw new InvalidArgumentException('Action cannot be empty.');
        }

        $description = trim($description);

        if ($description === '') {
            throw new InvalidArgumentException('Description cannot be empty.');
        }

        $entityType = trim($entityType);

        if ($entityType === '') {
            throw new InvalidArgumentException('Entity Type cannot be empty.');
        }

        if ($this->helper->filterInt($entityId, 1) === false) {
            throw new InvalidArgumentException('Entity ID must be at least 1.');
        }

        if ($this->helper->filterInt($actorId, 1) === false) {
            throw new InvalidArgumentException('Actor User ID must be at least 1.');
        }

        $this->repository->insert(
            action: $action,
            description: $description,
            entityType: $entityType,
            entityId: $entityId,
            actorId: $actorId
        );
    }

    public function filter(string $search, string $filter, string $sort, string $from, string $to): array {
        if ($filter !== 'all' && !in_array($filter, $this->repository->fetchUniqueActions(), true)) {
            return $this->helper->payload(
                status: 422,
                message: 'Filter is not a valid selection.',
                title: 'Invalid Filter'
            );
        }

        if (!in_array($sort, self::SORT_KEYS, true)) {
            return $this->helper->payload(
                status: 422,
                message: 'Sort is not a valid selection.',
                title: 'Invalid Sort'
            );
        }

        if ($from !== '' && $to !== '' && $from > $to) {
            return $this->helper->payload(
                status: 422,
                message: 'From date must be on or before to date.',
                title: 'Invalid Date'
            );
        }

        $storedAuditLogs = $this->repository->filterItems(
            search: $search,
            filter: $filter,
            sort: $sort,
            from: $from,
            to: $to
        );

        return $this->helper->payload(
            status: 200,
            message: 'Audit logs loaded.',
            title: 'Audit Logs',
            data: $storedAuditLogs
        );
    }

    public function listActions(): array {
        return $this->repository->fetchUniqueActions();
    }
}
