<?php
declare(strict_types=1);

namespace Core;

use Closure;
use LogicException;

final  class Router {
    private array $routes = [];
    private array $groupMiddleware = [];

    public function get(string $path, array $action): Route {
        return $this->add('GET', $path, $action);
    }

    public function post(string $path, array $action): Route {
        return $this->add('POST', $path, $action);
    }

    private function add(string $method, string $path, array $action): Route {
        if (isset($this->routes[$path][$method])) {
            throw new LogicException("Duplicate route: {$method} {$path}");
        }

        $route = new Route($action, $this->groupMiddleware);
        $this->routes[$path][$method] = $route;

        return $route;
    }

    public function group(array $middlewares, Closure $register): void {
        $previous = $this->groupMiddleware;
        $this->groupMiddleware = [...$previous, ...$middlewares];

        try {
            $register($this);
        } finally {
            $this->groupMiddleware = $previous;
        }
    }

    public function dispatch(string $method, string $uri, App $app): array {
        $path = $this->normalizePath($uri);
        $methods = $this->routes[$path] ?? null;

        if ($methods === null) {
            $responsePayload = $app->helper->responsePayload(
                status: 404,
                message: 'The requested resource could not be found.',
                title: 'Not Found'
            );

            return $app->error($path, $responsePayload);
        }

        $route = $methods[$method] ?? null;

        if ($route === null) {
            $responsePayload = $app->helper->responsePayload(
                status: 405,
                message: 'The requested HTTP method is not allowed.',
                title: 'Method Not Allowed'
            );

            $response = $app->error($path, $responsePayload);
            $response['headers']['Allow'] = implode(', ', array_keys($methods));

            return $response;
        }

        $next = static function () use ($route, $app): array {
            [$controllerClass, $action] = $route->action;

            $controller = new $controllerClass();

            return $controller->$action($app);
        };

        foreach (array_reverse($route->middlewares) as $middlewareClass) {
            $following = $next;
            $next = static function () use ($middlewareClass, $app, $following): array {
                $middleware = new $middlewareClass();

                return $middleware->handle($app, $following);
            };
        }

        return $next();
    }

    private function normalizePath(string $uri): string {
        $path = explode('?', $uri, 2)[0];
        $lowercasePath = strtolower($path);

        if (str_ends_with($lowercasePath, '/index.php')) {
            return substr($path, 0, -strlen('index.php'));
        }

        if (str_ends_with($lowercasePath, '.php')) {
            return substr($path, 0, -strlen('.php'));
        }

        return $path;
    }
}
