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

    public function responsePayload(int $status, string $message, string $title, mixed $data = null, array $additional = []):
        array {
        return [
            'result' => [
                'success' => $status >= 200 && $status < 300,
                'status' => $status,
                'title' => $title,
                'message' => $message
            ],
            'data' => $data,
            ...$additional
        ];
    }

    public function escape(string $text): string {
        return htmlspecialchars($text, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
    }

    public function filterInt(mixed $value, int $minRange, bool $allowMaxRange = false, int $maxRange = 0): int|false {
        $options = ['min_range' => $minRange];

        if ($allowMaxRange) {
            $options['max_range'] = $maxRange;
        }

        return filter_var($value, FILTER_VALIDATE_INT, ['options' => $options]);
    }

    public function isValidDate(mixed $value): bool {
        if ($value === '') {
            return false;
        }

        if (!is_string($value) || preg_match('/\A([0-9]{4})-([0-9]{2})-([0-9]{2})\z/', $value, $parts) !== 1) {
            return false;
        }

        return checkdate((int) $parts[2], (int) $parts[3], (int) $parts[1]);
    }

    public function isValidDateTime(mixed $value): bool {
        $pattern = '/\A([0-9]{4}-[0-9]{2}-[0-9]{2})T' . '(?:[01][0-9]|2[0-3]):[0-5][0-9]\z/';

        if (!is_string($value) || preg_match($pattern, $value, $parts) !== 1) {
            return false;
        }

        return $this->isValidDate($parts[1]);
    }

    /*
    public function validateImages(mixed $images): array {
        $images ??= ['error' => [], 'tmp_name' => []];

        if (
            !is_array($images)
            || !is_array($images['error'] ?? null)
            || !is_array($images['tmp_name'] ?? null)
            || array_keys($images['error']) !== array_keys($images['tmp_name'])
        ) {
            return $this->payload(
                status: 422,
                message: 'Select images using the file picker.',
                title: 'Invalid Images'
            );
        }

        $fileInfo = new finfo(FILEINFO_MIME_TYPE);
        $allowedTypes = ['image/jpeg', 'image/png', 'image/webp', 'image/gif'];
        $imageIndices = [];

        foreach ($images['error'] as $index => $error) {
            $path = $images['tmp_name'][$index];
            if ($error === UPLOAD_ERR_NO_FILE && $path === '') {
                continue;
            }

            if ($error === UPLOAD_ERR_INI_SIZE || $error === UPLOAD_ERR_FORM_SIZE) {
                return $this->payload(
                    status: 422,
                    message: 'Select smaller images. An image exceeds the upload size limit.',
                    title: 'Invalid Featured Images'
                );
            }

            if ($error !== UPLOAD_ERR_OK || !is_string($path) || !is_uploaded_file($path)) {
                return $this->payload(
                    status: 422,
                    message: 'Select images again. An image could not be uploaded.',
                    title: 'Invalid Featured Images'
                );
            }

            if (!in_array($fileInfo->file($path), $allowedTypes, true)) {
                return $this->payload(
                    status: 422,
                    message: 'Select images in JPEG, PNG, WebP, or GIF format.',
                    title: 'Invalid Featured Images'
                );
            }

            $imageIndices[] = $index;
        }

        return $this->payload(
            status: 200,
            message: 'The images passed validation.',
            title: 'Validation Passed',
            data: $imageIndices
        );
    }
    */
}
