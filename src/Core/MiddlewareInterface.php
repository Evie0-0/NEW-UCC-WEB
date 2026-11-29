<?php
declare(strict_types=1);

namespace Core;

use Closure;

interface MiddlewareInterface {
    public function handle(App $app, Closure $next): array;
}
