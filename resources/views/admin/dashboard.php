<?php
declare(strict_types=1);
?>

<!DOCTYPE html>
<html lang="en">
    <?= $this->render('admin/partials/head', $data) ?>
<body>
    <?= $this->render('admin/partials/header', $data) ?>
    <?= $this->render('admin/partials/sidebar', $data) ?>

    <main>
        <p>This is the Dashboard</p>
    </main>
</body>
</html>
