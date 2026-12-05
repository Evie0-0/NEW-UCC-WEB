<?php
declare(strict_types=1);

$env = $_ENV['APP_ENV'] ?? 'production';
$allowedEnvironments = [
    'development',
    'production',
];

if (!in_array($env, $allowedEnvironments, true)) {
    throw new RuntimeException('Invalid application environment.');
}

return [
    'name' => 'University of Caloocan City',
    'env' => $env,
    'debug' => $env === 'development' && filter_var($_ENV['APP_DEBUG'] ?? false, FILTER_VALIDATE_BOOL),
    'timezone' => 'Asia/Manila',
];
