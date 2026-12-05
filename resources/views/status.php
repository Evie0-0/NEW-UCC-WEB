<?php
declare(strict_types=1);

$status = (string) ($data['result']['status'] ?? 500);
$title = $data['result']['title'] ?? 'Internal Server Error';
$message = $data['result']['message'] ?? 'Something unexpected went wrong.';
$guide = $data['guide'] ?? 'Contact your administrator for more information.';
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error <?= $this->helper->escape($status) ?></title>
</head>
<body>
    <main>
        <h1><?= $this->helper->escape("$status - $title") ?></h1>
        <p><?= $this->helper->escape($message) ?></p>

        <p><small><?= $this->helper->escape($guide) ?></small></p>

        <?php if (isset($data['action']['url'], $data['action']['label'])): ?>
            <p>
                <a href="<?= $this->helper->escape($data['action']['url']) ?>">
                    <?= $this->helper->escape($data['action']['label']) ?>
                </a>
            </p>
        <?php endif; ?>
    </main>
</body>
</html>
