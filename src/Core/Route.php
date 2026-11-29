<?php
declare(strict_types=1);

namespace Core;

final class Route {
    public function __construct(
        public readonly array $action,
        public array $middlewares = []
    ) {}

    public function middleware(string ...$classes): self {
        foreach ($classes as $class) {
            $this->middlewares[] = $class;
        }

        return $this;
    }
}
