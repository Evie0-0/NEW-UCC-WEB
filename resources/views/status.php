<?php
declare(strict_types=1);

$status = (string) ($data['result']['status'] ?? 500);
$title = $data['result']['title'] ?? 'Internal Server Error';
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= $this->helper->escape("$status - $title") ?></title>
</head>
<body>
    <main>
        <h1><?= $this->helper->escape("$status - $title") ?></h1>
        <p><?= $this->helper->escape($data['result']['message'] ?? 'Something unexpected happened.') ?></p>

        <?php if (isset($data['hint']) && $data['hint'] !== ''): ?>
            <p>Hint: <?= $this->helper->escape($data['hint']) ?></p>
        <?php endif; ?>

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
