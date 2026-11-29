<?php
declare(strict_types=1);

namespace Helpers;

use finfo;
use Throwable;

final class Helper {
    public function errorLog(Throwable $e): void {
        error_log(sprintf(
            '[%s] %s | %s:%d',
            $e::class,
            str_replace(["\r", "\n"], '', $e->getMessage()),
            basename($e->getFile()),
            $e->getLine()
        ));
    }

    public function payload(int $status, string $message, ?string $title = null, mixed $data = null, array $additional = []): array {
        return [
            'result' => [
                'success' => $status >= 200 && $status < 300,
                'status' => $status,
                'title' => $title ?? 'Unknown Status',
                'message' => $message
            ],
            'data' => $data,
            ...$additional
        ];
    }

    public function escape(string $text): string {
        return htmlspecialchars($text, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
    }

    public function filterInt(mixed $input, int $minRange, bool $allowMaxRange = false, int $maxRange = 0): int|false {
        $options = ['min_range' => $minRange];

        if ($allowMaxRange) {
            $options['max_range'] = $maxRange;
        }

        return filter_var($input, FILTER_VALIDATE_INT, ['options' => $options]);
    }

    public function validateImage(mixed $image): array {
        $image ??= ['error' => [], 'tmp_name' => []];

        if (
            !is_array($image)
            || !is_array($image['error'] ?? null)
            || !is_array($image['tmp_name'] ?? null)
            || array_keys($image['error']) !== array_keys($image['tmp_name'])
        ) {
            return $this->payload(
                status: 422,
                message: 'Select featured images using the file picker.',
                title: 'Invalid Featured Images'
            );
        }

        $fileInfo = new finfo(FILEINFO_MIME_TYPE);
        $allowedTypes = ['image/jpeg', 'image/png', 'image/webp', 'image/gif'];
        $imageIndices = [];

        foreach ($image['error'] as $index => $error) {
            $path = $image['tmp_name'][$index];
            if ($error === UPLOAD_ERR_NO_FILE && $path === '') {
                continue;
            }

            if ($error === UPLOAD_ERR_INI_SIZE || $error === UPLOAD_ERR_FORM_SIZE) {
                return $this->payload(
                    status: 422,
                    message: 'Select smaller featured images. An image exceeds the upload size limit.',
                    title: 'Invalid Featured Images'
                );
            }

            if ($error !== UPLOAD_ERR_OK || !is_string($path) || !is_uploaded_file($path)) {
                return $this->payload(
                    status: 422,
                    message: 'Select the featured images again. An image could not be uploaded.',
                    title: 'Invalid Featured Images'
                );
            }

            if (!in_array($fileInfo->file($path), $allowedTypes, true)) {
                return $this->payload(
                    status: 422,
                    message: 'Select featured images in JPEG, PNG, WebP, or GIF format.',
                    title: 'Invalid Featured Images'
                );
            }

            $imageIndices[] = $index;
        }

        return $this->payload(
            status: 200,
            message: 'The featured images passed validation.',
            title: 'Validation Passed',
            data: $imageIndices
        );
    }
}
