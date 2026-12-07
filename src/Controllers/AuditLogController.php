<?php
declare(strict_types=1);

namespace Controllers;

use Core\App;
use Repositories\AuditLogRepository;
use Services\AuditLogService;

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

        $from = $_GET['from'] ?? '';

        if ($from !== '' && !$app->helper->isValidDate($from)) {
            return $app->json($app->helper->responsePayload(
                status: 422,
                message: 'From date is not a valid date.',
                title: 'Invalid From Date'
            ));
        }

        $to = $_GET['to'] ?? '';

        if ($to !== '' && !$app->helper->isValidDate($to)) {
            return $app->json($app->helper->responsePayload(
                status: 422,
                message: 'To date is not a valid date.',
                title: 'Invalid To Date'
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

        $service = new AuditLogService(new AuditLogRepository($app->connection()), $app->helper);

        return $app->json($service->entries(
            search: $search,
            action: $action,
            sort: $sort,
            from: $from,
            to: $to,
            page: $page
        ));
    }

    public function preview(App $app): array {
        $idInput = $_GET['id'] ?? '';
        $id = is_string($idInput) ? $app->helper->filterInt($idInput, 1) : false;

        if ($id === false) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Audit Log ID must be a whole number of 1 or higher.',
                title: 'Invalid Audit Log ID'
            ));
        }

        $service = new AuditLogService(new AuditLogRepository($app->db()), $app->helper);

        return $app->json($service->preview($id));
    }
}
