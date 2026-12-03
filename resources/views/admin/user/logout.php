<?php
declare(strict_types=1);
?>

<!DOCTYPE html>
<html lang="en">
<?= $this->render('admin/partials/head', $data) ?>
<body>
    <main>
        <h1>Log Out</h1>

        <form id="form" method="post">
            <input type="hidden" name="csrf_token" value="<?= $this->helper->escape($data['csrf_token']) ?>">

            <p>Are you sure you want to log out?</p>

            <a href="/admin/" id="cancel-link">Cancel</a>
            <button type="submit" id="logout-btn">Log Out</button>
        </form>
    </main>
</body>
</html>
