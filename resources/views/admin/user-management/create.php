<?php
declare(strict_types=1);
?>

<!DOCTYPE html>
<html lang="en">
    <?= $this->partial('admin', 'head', $data) ?>
<body>
    <?= $this->partial('admin', 'header', $data) ?>
    <?= $this->partial('admin', 'sidebar', $data) ?>

    <main>
        <form id="form" method="post" action="/api/users/create">
            <input type="hidden" name="csrf_token" value="<?= $this->helper->escape($data['csrf_token']) ?>">

            <button type="button" id="back-btn">Back</button>

            <div>
                <label for="username">Username</label>
                <input type="text" id="username" name="username" maxlength="50" required>
            </div>

            <div>
                <label for="email">Email</label>
                <input type="email" id="email" name="email" maxlength="200" required>
            </div>

            <div>
                <label for="role">Role</label>
                <select id="role" name="role" required>
                    <option value="admin" selected>Admin</option>
                    <option value="superadmin">Superadmin</option>
                </select>
            </div>

            <div>
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>

            <div>
                <label for="confirm-password">Confirm Password</label>
                <input type="password" id="confirm-password" name="confirm_password" required>
            </div>


            <div>
                <p>Email Verification</p>

                <div>
                    <label>
                        <input type="radio" name="email_verification" value="verify" checked>
                        Verify by email code
                    </label>
                </div>
                <div>
                    <label>
                        <input type="radio" name="email_verification" value="skip">
                        Skip email verification
                    </label>
                </div>
            </div>

            <div id="email-code-controls">
                <button type="button" id="send-code-btn">Send Code</button>

                <div>
                    <label for="verification-code">Verification Code</label>
                    <input type="text" id="verification-code" name="verification_code" inputmode="numeric" pattern="[0-9]{6}" maxlength="6">
                </div>
            </div>

            <button type="submit" id="create-btn">Create</button>
        </form>
    </main>
</body>
</html>
