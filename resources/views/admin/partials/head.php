<?php
declare(strict_types=1);

$pageTitle = $data['site']['page_title'] ?? '';
$titleSuffix = $data['site']['admin_title_suffix'] ?? null;
$title = $pageTitle . (is_string($titleSuffix) ? (' | ' . $titleSuffix) : '');
$files = $data['files'] ?? [];
?>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= $this->helper->escape($title) ?></title>

    <script src="https://unpkg.com/lucide@latest" defer></script>

    <?php foreach ((array) ($files['css'] ?? []) as $path): ?>
        <link rel="stylesheet" href="<?= $this->helper->escape($this->asset($path)) ?>">
    <?php endforeach; ?>

    <?php foreach ((array) ($files['js'] ?? []) as $path): ?>
        <script type="module" src="<?= $this->helper->escape($this->asset($path)) ?>"></script>
    <?php endforeach; ?>

    <script type="module" src="<?= $this->helper->escape($this->asset('admin/js/user/logout-channel.js')) ?>"></script>
</head>
