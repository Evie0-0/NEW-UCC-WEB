<?php
declare(strict_types=1);

namespace Core;

use Helpers\Helper;
use PDO;

final class App {
    private ?PDO $connection = null;
    private ?ViewRenderer $renderer = null;
    private ?array $settings = null;

    public function __construct(
        private readonly array $config,
        public readonly Helper $helper = new Helper()
    ) {}

    public function connection(): PDO {
        $profile = $this->config['app']['env'];

        return $this->connection ??= (new Database($this->config['database'][$profile]))->connection();
    }

    public function settings(string $section): array {
        if ($this->settings === null) {
            $query = 'SELECT name, value, section FROM settings';
            $statement = $this->connection()->query($query);

            $settingsByGroup = [];

            foreach ($statement->fetchAll() as $row) {
                $settingsByGroup[$row['section']][$row['name']] = $row['value'];
            }

            $this->settings = $settingsByGroup;
        }

        return $this->settings[$section] ?? [];
    }

    public function maintenanceMessage(): ?string {
        $settings = $this->settings('maintenance');

        if (!filter_var($settings['maintenance_enabled'] ?? '0', FILTER_VALIDATE_BOOLEAN)) {
            return null;
        }

        return $settings['maintenance_message'] ?? 'The site is temprorarily unavailable.';
    }

    public function page(string $view, array $responsePayload): array {
        if ($view !== 'status') {
            $responsePayload['site'] = [
                ...$this->settings('site'),
                ...($responsePayload['site'] ?? [])
            ];
        }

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

    public function error(string $uri, array $responsePayload): array {
        $path = explode('?', $uri, 2)[0];

        if (str_starts_with($path, '/api/')) {
            return $this->json($responsePayload);
        }

        return $this->page('status', $responsePayload);
    }
}
