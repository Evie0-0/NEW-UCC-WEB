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

        $excerpt = $_POST['excerpt'] ?? null;

        if (!is_string($excerpt) || !mb_check_encoding($excerpt, 'UTF-8')) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Enter the excerpt as valid UTF-8 text.',
                title: 'Invalid Excerpt'
            ));
        }

        if (strlen($excerpt) > 65_535) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Shorten the excerpt to fit the 65,535-byte limit, including formatting.',
                title: 'Invalid Excerpt'
            ));
        }

        $excerptText = html_entity_decode(strip_tags($excerpt), ENT_QUOTES | ENT_HTML5, 'UTF-8');

        if (preg_match('/\S/u', $excerptText) !== 1) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Enter an excerpt with some text.',
                title: 'Invalid Excerpt'
            ));
        }

        $content = $_POST['content'] ?? null;

        if (!is_string($content) || !mb_check_encoding($content, 'UTF-8')) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Enter the content as valid UTF-8 text.',
                title: 'Invalid Content'
            ));
        }

        $contentText = html_entity_decode(strip_tags($content), ENT_QUOTES | ENT_HTML5, 'UTF-8');

        if (preg_match('/\S/u', $contentText) !== 1) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Enter post content with some text.',
                title: 'Invalid Content'
            ));
        }

        $featuredImages = $_FILES['featured_image'] ?? ['error' => [], 'tmp_name' => []];
        $imageValidation = $app->helper->validateImages($featuredImages);

        if ($imageValidation['result']['status'] !== 200) {
            return $app->json($imageValidation);
        }

        $submittedFeaturedImageOrder = $_POST['featured_image_order'] ?? [];

        if (!is_array($submittedFeaturedImageOrder) || !array_is_list($submittedFeaturedImageOrder)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Submit the featured image order as a list.',
                title: 'Invalid Image Order'
            ));
        }

        $featuredImageOrder = [];

        foreach ($featuredImageOrder as $value) {
            $index = is_string($value) ? $app->helper->filterInt($value, 0) : false;

            if ($index === false) {
                return $app->json($app->helper->payload(
                    status: 422,
                    message: 'Each entry in the featured image order must be a nonnegative whole number.',
                    title: 'Invalid Image Order'
                ));
            }

            $featuredImageOrder[] = $index;
        }

        $category = $_POST['category'] ?? null;

        if (!is_string($category)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'The category must be provided as text.',
                title: 'Invalid Category'
            ));
        }

        $status = $_POST['status'] ?? null;

        if (!is_string($status)) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'The status must be provided as text.',
                title: 'Invalid Status'
            ));
        }

        $dateTimePattern = '/\A([0-9]{4})-([0-9]{2})-([0-9]{2})T(?:[01][0-9]|2[0-3]):[0-5][0-9]\z/';
        $publishedAt = $_POST['published_at'] ?? '';

        if ($publishedAt !== '' && (!is_string($publishedAt)
            || preg_match($dateTimePattern, $publishedAt, $publishedParts) !== 1
            || !checkdate((int) $publishedParts[2], (int) $publishedParts[3], (int) $publishedParts[1])
        )) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Enter a valid publish date and time.',
                title: 'Invalid Date and Time'
            ));
        }

        $expiresAt = $_POST['expires_at'] ?? '';

        if ($expiresAt !== '' && (
            !is_string($expiresAt)
            || preg_match($dateTimePattern, $expiresAt, $expirationParts) !== 1
            || !checkdate((int) $expirationParts[2], (int) $expirationParts[3], (int) $expirationParts[1])
        )) {
            return $app->json($app->helper->payload(
                status: 422,
                message: 'Enter a valid expiration date and time.',
                title: 'Invalid Date and Time'
            ));
        }

        // Placeholder until the remaining create steps are wired up.
        return ['status' => 204, 'headers' => [], 'body' => ''];
    }
}
