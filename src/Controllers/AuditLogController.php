<?php
declare(strict_types=1);

namespace Controllers;

use Core\App;
use Repositories\AuditLogRepository;
use Services\AuditLogService;
use Throwable;

final class AuditLogController {
    public function filterOptions(App $app): array {
        $service = new AuditLogService(new AuditLogRepository($app->connection()), $app->helper);

        return $app->json($service->filterOptions());
    }

    public function entries(App $app): array {
        $search = $_GET['q'] ?? '';

        if (!is_string($search)) {
            return $app->json($app->helper->responsePayload(
                status: 422,
                message: 'Search query must be a text.',
                title: 'Invalid Search Query'
            ));
        }

        $search = trim($search);
        $action = $_GET['action'] ?? 'all';

        if (!is_string($action)) {
            return $app->json($app->helper->responsePayload(
                status: 422,
                message: 'Action must be a text.',
                title: 'Invalid Action'
            ));
        }

        $sort = $_GET['sort'] ?? 'added_desc';

        if (!is_string($sort)) {
            return $app->json($app->helper->responsePayload(
                status: 422,
                message: 'Sort must be a text.',
                title: 'Invalid Sort'
            ));
        }

        $startDate = $_GET['start_date'] ?? '';

        if ($startDate !== '' && !$app->helper->isValidDate($startDate)) {
            return $app->json($app->helper->responsePayload(
                status: 422,
                message: 'Start date is not a valid date.',
                title: 'Invalid Start Date'
            ));
        }

        $endDate = $_GET['end_date'] ?? '';

        if ($endDate !== '' && !$app->helper->isValidDate($endDate)) {
            return $app->json($app->helper->responsePayload(
                status: 422,
                message: 'End date is not a valid date.',
                title: 'Invalid End Date'
            ));
        }

        $pageInput = $_GET['page'] ?? '1';
        $page = is_string($pageInput) ? $app->helper->filterInt($pageInput, 1) : false;

        if ($page === false) {
            return $app->json($app->helper->responsePayload(
                status: 422,
                message: 'Page number must an integer.',
                title: 'Invalid Page Number'
            ));
        }

        $connection = $app->connection();
        $service = new AuditLogService(new AuditLogRepository($connection), $app->helper);

        $connection->exec('SET TRANSACTION ISOLATION LEVEL REPEATABLE READ, READ ONLY');
        $connection->beginTransaction();

        try {

            $responsePayload = $service->entries(
                search: $search,
                action: $action,
                sort: $sort,
                startDate:  $startDate,
                endDate: $endDate,
                page: $page
            );

            $connection->commit();
        } catch (Throwable $error) {
            if ($connection->inTransaction()) {
                $connection->rollBack();
            }

            throw $error;
        }

        return $app->json($responsePayload);
    }

    public function count(App $app): array {
        $service = new AuditLogService(new AuditLogRepository($app->connection()), $app->helper);

        return $app->json($service->count());
    }

    public function entry(App $app): array {
        $idInput = $_GET['id'] ?? '';
        $id = is_string($idInput) ? $app->helper->filterInt($idInput, 1) : false;

        if ($id === false) {
            return $app->json($app->helper->responsePayload(
                status: 422,
                message: 'Audit log ID must be a whole number of 1 or higher.',
                title: 'Invalid Audit Log ID'
            ));
        }

        $service = new AuditLogService(new AuditLogRepository($app->connection()), $app->helper);

        return $app->json($service->entry($id));
    }
}
