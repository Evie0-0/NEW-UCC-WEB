<?php
declare(strict_types=1);
use Dotenv\Dotenv;
use Helpers\Helper;

define('BASE_PATH', __DIR__);

error_reporting(E_ALL);
ini_set('display_errors', '0');
ini_set('display_startup_errors', '0');
ini_set('log_errors', '1');

$logsDirectory = BASE_PATH . '/storage/logs';

if (!is_dir($logsDirectory)) {
    if (!mkdir($logsDirectory, 0755, true) && !is_dir($logsDirectory)) {
        throw new RuntimeException('Failed to create logs directory.');
    }
}

ini_set('error_log', $logsDirectory . '/error.log');

require_once BASE_PATH . '/vendor/autoload.php';

Dotenv::createImmutable(BASE_PATH)->load();

$appConfig = require BASE_PATH . '/config/app.php';

if ($appConfig['debug']) {
    ini_set('display_errors', '1');
    ini_set('display_startup_errors', '1');
} else {
    $errorLog = (new Helper())->errorLog(...);

    set_exception_handler(
        static function (Throwable $exception) use ($errorLog): void {
            $errorLog($exception);

            if (PHP_SAPI !== 'cli' && !headers_sent()) {
                http_response_code(500);
            }

            exit;
        }
    );

    set_error_handler(
        static function (int $severity, string $message, string $file, int $line) use ($errorLog): bool {
            if ((error_reporting() & $severity) === 0) {
                return false;
            }

            $errorLog(new ErrorException($message, 0, $severity, $file, $line));

            return true;
        },
        E_WARNING | E_USER_WARNING | E_NOTICE | E_USER_NOTICE | E_DEPRECATED | E_USER_DEPRECATED
    );
}

$config = [
    'app' => $appConfig,
    'database' => require BASE_PATH . '/config/database.php'
];

if (!date_default_timezone_set($config['app']['timezone'])) {
    throw new RuntimeException('Invalid application timezone.');
}

return $config;
