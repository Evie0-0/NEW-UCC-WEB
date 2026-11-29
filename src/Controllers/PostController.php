<?php
declare(strict_types=1);

namespace Controllers;

use Core\App;

final class PostController {
    public function create(App $app): array {
        $title = $_POST['title'] ?? null;

        if (!is_string($title)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Enter the title as text.',
                title: 'Invalid Title'
            ));
        }

        $title = trim($title);

        if (preg_match('/\S/u', $title) !== 1 || mb_strlen($title, 'UTF-8') > 200) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Enter a nonblank title of up to 200 characters.',
                title: 'Invalid Title'
            ));
        }

        $slug = $_POST['slug'] ?? null;

        if (!is_string($slug)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'The generated slug must be provided as text.',
                title: 'Invalid Slug'
            ));
        }

        $slug = trim($slug);

        if (strlen($slug) > 250 || preg_match('/\A[a-z0-9]+(?:-[a-z0-9]+)*\z/', $slug) !== 1) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'The generated slug must be 1-250 characters, using lowercase letters and digits with single
                    hypens between words.',
                title: 'Invalid Slug'
            ));
        }


    }
}
