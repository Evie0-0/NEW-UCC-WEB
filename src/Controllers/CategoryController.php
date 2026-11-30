<?php
declare(strict_types=1);

namespace Controllers;

use Core\App;

final class CategoryController {
    public function fetchActiveByEntityType(App $app): array {
        $entityType = $_GET['entity_type'] ?? null;

        if (!is_string($entityType)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'The Entity Type must be provided as text.',
                title: 'Invalid Entity Type'
            ));
        }

        $entityType = trim($entityType);

        if ($entityType === '') {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Provide a Entity Type.',
                title: 'Invalid Entity Type'
            ));
        }

    }
}
