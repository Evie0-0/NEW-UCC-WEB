<?php
declare(strict_types=1);

namespace Core;

use Helpers\Helper;
use PDO;

final class App {
    private ?PDO $connection = null;
    private ?ViewRenderer $renderer = null;

    public function __construct(
        private readonly array $config,
        public readonly Helper $helper = new Helper()
    ) {}

    public function connection(): PDO {
        return $this->connection ??= (new Database($this->config['database']))->connection();
    }

    public function maintenanceMessage(): ?string {
        $maintenance = $this->config['app']['maintenance'];

        return $maintenance['enabled'] ? $maintenance['message'] : null;
    }

    public function page(string $view, array $responsePayload): array {
        $responsePayload['site'] = array_replace($this->config['app']['site'], $responsePayload['site'] ?? []);

        $this->renderer ??= new ViewRenderer(BASE_PATH, $this->helper);

        return [
            'status' => $responsePayload['result']['status'],
            'headers' => ['Content-Type' => 'text/html; charset=UTF-8'],
            'body' => $this->renderer->render($view, $responsePayload)
        ];
    }

    public function json(array $responsePayload): array {
        return [
            'status' => $responsePayload['result']['status'],
            'headers' => ['Content-Type' => 'application/json'],
            'body' => json_encode($responsePayload, JSON_THROW_ON_ERROR)
        ];
    }

    public function error(string $path, array $responsePayload): array {
        if (str_starts_with($path, '/api/')) {
            return $this->json($responsePayload);
        }

        return $this->page('status', $responsePayload);
    }
}
