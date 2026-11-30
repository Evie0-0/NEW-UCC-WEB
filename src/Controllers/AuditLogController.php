<?php
declare(strict_types=1);

namespace Controllers;

use Core\App;
use Repositories\AuditLogRepository;
use Services\AuditLogService;

final class AuditLogController {
    public function filter(App $app): array {
        $search = $_GET['q'] ?? '';

        if (!is_string($search)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Search query must be a text.',
                title: 'Invalid Search Query'
            ));
        }

        $search = trim($search);
        $filter = $_GET['filter'] ?? '';

        if (!is_string($filter)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Filter must be a text.',
                title: 'Invalid Filter'
            ));
        }

        $sort = $_GET['sort'] ?? '';

        if (!is_string($sort)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Sort must be a text.',
                title: 'Invalid Sort'
            ));
        }

        $from = $_GET['from'] ?? '';

        if ($from !== '' && !$app->helper->isValidDate($from)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'From date is not a valid date.',
                title: 'Invalid From Date'
            ));
        }

        $to = $_GET['to'] ?? '';

        if ($to !== '' && !$app->helper->isValidDate($to)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'To date is not a valid date.',
                title: 'Invalid To Date'
            ));
        }

        $service = new AuditLogService(new AuditLogRepository($app->db()), $app->helper);

        return $app->json($service->filter(
            search: $search,
            filter: $filter,
            sort: $sort,
            from: $from,
            to: $to
        ));
    }
}
