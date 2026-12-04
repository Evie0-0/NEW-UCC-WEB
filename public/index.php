<?php
declare(strict_types=1);

use Core\App;
use Core\Router;

$config = require dirname(__DIR__) . '/bootstrap.php';

session_name('UCCSESSID');
ini_set('session.use_strict_mode', '1');
ini_set('session.use_only_cookies', '1');

$sessionLifetime = 7 * 24 * 60 * 60; // 604,800 seconds = 7 days

ini_set('session.gc_maxlifetime', (string) $sessionLifetime);

session_set_cookie_params([
    'lifetime' => $sessionLifetime,
    'path' => '/',
    'secure' => !empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off',
    'httponly' => true,
    'samesite' => 'Lax'
]);

$app = new App($config);
$router = new Router();

$method = $_SERVER['REQUEST_METHOD'];
$uri = $_SERVER['REQUEST_URI'];

try {
    $registerWebRoutes = require BASE_PATH . '/routes/web.php';
    $registerApiRoutes = require BASE_PATH . '/routes/api.php';

    $registerWebRoutes($router);
    $registerApiRoutes($router);

    $response = $router->dispatch($method, $uri, $app);
} catch (Throwable $e) {
    $app->helper->errorLog($e);

    $payload = $app->helper->responsePayload(
        status: 500,
        message: 'Something went wrong. Please try again later.',
        title: 'Internal Server Error',
        additional: ['guide' => 'If the problem persists, please contact your system administrator for assistance.']
    );

    $path = explode('?', $uri, 2)[0];
    $response = $app->error($path, $payload);
}

http_response_code($response['status']);

foreach ($response['headers'] as $name => $value) {
    header($name . ': ' . $value);
}

echo $response['body'];
