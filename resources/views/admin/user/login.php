<?php
declare(strict_types=1);
?>

<!DOCTYPE html>
<html lang="en">
<?= $this->render('admin/partials/head', $data) ?>
<body>
    <main>
        <h1>Login</h1>

        <form id="form" method="post">
            <input type="hidden" name="csrf_token" value="<?= $this->helper->escape($data['csrf_token']) ?>">

            <div>
                <label for="username">Username</label>
                <input type="text" id="username" name="username" autocomplete="username" required>
            </div>

            <div>
                <label for="password">Password</label>
                <input type="password" id="password" name="password" autocomplete="current-password" required>

                <button type="button" id="toggle-password">[Visible]</button>
            </div>

            <button type="submit" id="login-btn">Login</button>
        </form>
    </main>
</body>
</html>
