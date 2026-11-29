<?php
declare(strict_types=1);

use Core\App;
use Core\Router;

$config = require dirname(__DIR__) . '/bootstrap.php';

session_name('UCCSESSID');
ini_set('session.use_strict_mode', '1');
ini_set('session.use_only_cookies', '1');

session_set_cookie_params([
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

    $payload = $app->helper->payload(
        status: 500,
        message: 'Something went wrong. Please try again later.',
        title: 'Internal Server Error'
    );

    $path = explode('?', $uri, 2)[0];
    $response = $app->error($path, $payload);
}

http_response_code($response['status']);

foreach ($response['headers'] as $name => $value) {
    header($name . ': ' . $value);
}

echo $response['body'];
