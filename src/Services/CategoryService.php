<?php
declare(strict_types=1);

namespace Services;

use Helpers\Helper;
use Repositories\CategoryRepository;

final class CategoryService {
    public function __construct(
        private readonly CategoryRepository $repository,
        private readonly Helper $helper
    ) {}

    public function options(string $entityType): array {

        return $this->helper->payload(
            status: 200,
            message: 'Active categories loaded.',
            title: 'Categories',
            data: $this->repository->fetchActiveByEntityType($entityType)
        );
    }
}
