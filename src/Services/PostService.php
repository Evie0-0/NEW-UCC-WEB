<?php
declare(strict_types=1);

namespace Services;

use Helpers\Helper;
use PDO;

final class PostService {
    public function __construct(
        private readonly PostRepository $repository,
        private readonly AuditLogService $auditLog,
        private readonly PDO $connection,
        private readonly Helper $helper
    ) {}

}
