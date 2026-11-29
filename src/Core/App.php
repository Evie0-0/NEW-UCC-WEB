<?php
declare(strict_types=1);

namespace Core;

use Helpers\Helper;
use PDO;

final class App {
    private ?PDO $conn = null;
    private ?ViewRenderer $renderer = null;

    public function __construct(
        private readonly array $config,
        public readonly Helper $helper = new Helper()
    ) {}

    public function db(): PDO {
        return $this->conn ??= (new Database($this->config['database']))->connect();
    }

    public function maintenanceMessage(): ?string {
        $maintenance = $this->config['app']['maintenance'];

        return $maintenance['enabled'] ? $maintenance['message'] : null;
    }

    public function page(string $view, array $payload): array {
        $payload['site'] = array_replace($this->config['app']['site'], $payload['site'] ?? []);

        $this->renderer ??= new ViewRenderer(BASE_PATH, $this->helper);

        return [
            'status' => $payload['result']['status'],
            'headers' => ['Content-Type' => 'text/html; charset=UTF-8'],
            'body' => $this->renderer->render($view, $payload)
        ];
    }

    public function json(array $payload): array {
        return [
            'status' => $payload['result']['status'],
            'headers' => ['Content-Type' => 'application/json'],
            'body' => json_encode($payload, JSON_THROW_ON_ERROR)
        ];
    }

    public function error(string $path, array $payload): array {
        if ($path === '/api' || str_starts_with($path, '/api/')) {
            return $this->json($payload);
        }

        return $this->page('status', $payload);
    }
}
