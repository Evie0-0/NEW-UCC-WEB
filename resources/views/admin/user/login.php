<?php
declare(strict_types=1);
?>

<!DOCTYPE html>
<html lang="en">
<?= $this->partial('admin', 'head', $data) ?>
<body>
    <main>
        <h1>Login</h1>

        <form id="form" method="post" action="/api/user/login">
            <input type="hidden" name="csrf_token" value="<?= $this->helper->escape($data['csrf_token']) ?>">

            <div>
                <label for="username">Username</label>
                <input type="text" id="username" name="username" data-sync required>
            </div>

            <div>
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>

            <button type="submit" id="login-btn">Login</button>
        </form>
    </main>
</body>
</html>
