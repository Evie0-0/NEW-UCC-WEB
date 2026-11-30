<?php
declare(strict_types=1);
?>

<!DOCTYPE html>
<html lang="en">
<?= $this->partial('admin', 'head', $data) ?>
<body>
    <main>
        <h1>Log Out</h1>

        <form id="form" method="post" action="/api/user/logout">
            <input type="hidden" name="csrf_token" value="<?= $this->helper->escape($data['csrf_token']) ?>">

            <p>Are you sure you want to log out?</p>

            <button type="button" id="cancel-btn">Cancel</button>
            <button type="submit" id="logout-btn">Log Out</button>
        </form>
    </main>
</body>
</html>
