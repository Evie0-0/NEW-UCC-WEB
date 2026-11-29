<?php
declare(strict_types=1);

namespace Core;

use Helpers\Helper;
use InvalidArgumentException;
use RuntimeException;
use Throwable;

final class ViewRenderer {
    public function __construct(
        private readonly string $basePath,
        private readonly Helper $helper
    ) {}

    public function render(string $view, array $payload): string {
        return $this->getContent($view, $payload);
    }

    public function partial(string $type, string $view, array $payload): string {
        return $this->getContent($type . '/partials/' . $view, $payload);
    }

    public function asset(string $path): string {
        return '/assets/' . ltrim($path, '/');
    }

    // Changed responsedata into data for easy access for pages
    private function getContent(string $view, array $data): string {
        if (!preg_match('~\A[a-zA-Z0-9_-]+(?:/[a-zA-Z0-9_-]+)*\z~D', $view)) {
            throw new InvalidArgumentException("Invalid view: {$view}.");
        }

        $file = $this->basePath . '/resources/views/' . $view . '.php';

        if (!is_file($file)) {
            throw new RuntimeException("View to render not found: {$view}");
        }

        $bufferLevel = ob_get_level();

        if (!ob_start()) {
            throw new RuntimeException('Failed to start output buffering.');
        }

        try {
            require $file;

            if (ob_get_level() !== $bufferLevel + 1) {
                throw new RuntimeException('View output buffers are unbalanced.');
            }

            $html = ob_get_clean();

            if ($html === false) {
                throw new RuntimeException('Failed to retrieve rendered view.');
            }

            return $html;
        } catch (Throwable $e) {
            while (ob_get_level() > $bufferLevel) {
                if (!ob_end_clean()) {
                    break;
                }
            }

            throw $e;
        }
    }
}
