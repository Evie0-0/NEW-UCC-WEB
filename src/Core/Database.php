<?php
declare(strict_types=1);

namespace Core;

use PDO;

final class Database {
    private ?PDO $connection = null;

    public function __construct(
        private readonly array $config
    ) {}

    public function connection(): PDO {
        if ($this->connection !== null) {
            return $this->connection;
        }

        $dsn = sprintf(
            '%s:host=%s;dbname=%s;charset=%s',
            $this->config['driver'],
            $this->config['host'],
            $this->config['database'],
            $this->config['charset'] ?? 'utf8mb4'
        );

        $this->connection = new PDO(
            $dsn,
            $this->config['username'],
            $this->config['password'],
            $this->config['options']
        );

        return $this->connection;
    }
}
