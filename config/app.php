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
    'base_path' => $_ENV['APP_BASE_PATH'] ?? '',
    'site' => [
        'public_title_suffix' => 'University of Caloocan City',
        'admin_title_suffix' => 'Content Management System',
    ],
    'env' => $env,
    'debug' => $env === 'development'
        && filter_var($_ENV['APP_DEBUG'] ?? false, FILTER_VALIDATE_BOOL),
    'timezone' => 'Asia/Manila',
    'maintenance' => [
        'enabled' => filter_var($_ENV['APP_MAINTENANCE'] ?? false, FILTER_VALIDATE_BOOL),
        'message' => 'The website is currently under maintenance. Please try again later.'
    ]
];
