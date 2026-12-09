<?php
declare(strict_types=1);

namespace Services;

use Helpers\Helper;
use InvalidArgumentException;
use Repositories\AuditLogRepository;

final class AuditLogService {
    private const SORT_KEYS = ['added_asc', 'added_desc', 'action_asc', 'action_desc'];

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
            throw new InvalidArgumentException('Entity ID must be a whole number 1 or greater.');
        }

        if ($this->helper->filterInt($actorId, 1) === false) {
            throw new InvalidArgumentException('Actor User ID must be a whole number 1 or greater.');
        }

        $this->repository->insert(
            action: $action,
            description: $description,
            entityType: $entityType,
            entityId: $entityId,
            actorId: $actorId
        );
    }

    public function filterOptions(): array {
        $dates = $this->repository->getDateRange();

        return $this->helper->responsePayload(
            status: 200,
            message: 'Audit actions fetched.',
            title: 'Audit Actions',
            data: [
                'actions' => $this->repository->getDistinctActions(),
                'defaults' => ['start_date' => $dates['min_date'] ?? '', 'end_date' => $dates['max_date'] ?? '']
            ]
        );
    }

    public function entries(string $search, string $action, string $sort, string $startDate, string $endDate, int $page): array {
        if ($action !== 'all' && !in_array($action, $this->repository->getDistinctActions())) {
            return $this->helper->responsePayload(
                status: 422,
                message: 'Action is not a valid selection.',
                title: 'Invalid Action'
            );
        }

        if (!in_array($sort, self::SORT_KEYS, true)) {
            return $this->helper->responsePayload(
                status: 422,
                message: 'Sort is not a valid selection.',
                title: 'Invalid Sort'
            );
        }

        if ($startDate !== '' && $endDate !== '' && $startDate > $endDate) {
            return $this->helper->responsePayload(
                status: 422,
                message: 'Start date must be on or before end date.',
                title: 'Invalid Date'
            );
        }

        if ($page < 1) {
            return $this->helper->responsePayload(
                status: 422,
                message: 'Page number must be a whole number of 1 or higher.',
                title: 'Invalid Page Number'
            );
        }

        $total = $this->repository->countFilteredEntries($search, $action, $startDate, $endDate);
        $maxPage = max(1, (int) ceil($total / AuditLogRepository::PAGE_SIZE));
        $currentPage = min($page, $maxPage);

        $storedAuditLogs = $this->repository->filterEntries(
            search: $search,
            action: $action,
            sort: $sort,
            startDate: $startDate,
            endDate: $endDate,
            page: $currentPage
        );

        return $this->helper->responsePayload(
            status: 200,
            message: 'Audit log entries fetched.',
            title: 'Audit Log Entries',
            data: $storedAuditLogs,
            additional: [
                'current_page' => $currentPage,
                'total_items' => $total,
                'total_entries' => $this->repository->countEntries(),
                'min_page' => 1,
                'max_page' => $maxPage
            ]
        );
    }

    public function count(): array {
        return $this->helper->responsePayload(
            status: 200,
            message: 'Audit logs count fetched.',
            title: 'Audit Logs Count',
            data: ['total_entries' => $this->repository->countEntries()]
        );
    }

    public function entry(int $id): array {
        $entry = $this->repository->getEntryById($id);

        if ($entry === false) {
            return $this->helper->responsePayload(
                status: 404,
                message: 'Audit log entry could not be found.',
                title: 'Audit Log Entry Not Found'
            );
        }

        return $this->helper->responsePayload(
            status: 200,
            message: 'Audit log entry fetched.',
            title: 'Audit Log Entry',
            data: $entry
        );
    }
}
