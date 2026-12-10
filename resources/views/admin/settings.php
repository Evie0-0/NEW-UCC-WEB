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
        <form id="form" method="post" enctype="multipart/form-data">
            <input type="hidden" name="csrf_token" value="<?= $this->helper->escape($data['csrf_token']) ?>">

            <button type="submit" id="save-btn" style="display: block; width: fit-content; margin-inline-start: auto;" disabled>Save</button>

            <section>
                <h2>Site</h2>

                <div>
                    <label for="site-name">Site name</label>
                    <input type="text" id="site-name" name="site_name">
                </div>

                <div>
                    <div>
                        <label for="public-title-suffix">Public title suffix</label>
                        <input type="text" id="public-title-suffix" name="public_title_suffix">
                    </div>

                    <div>
                        <label for="admin-title-suffix">Admin title suffix</label>
                        <input type="text" id="admin-title-suffix" name="admin_title_suffix">
                    </div>
                </div>

                <div>
                    <h3>Site logo</h3>

                    <img id="logo-preview" alt="Site logo" hidden>
                    <input type="file" id="logo" name="logo" accept="image/jpeg,image/png,image/webp" hidden>
                    <button type="button" id="choose-logo-btn">Choose</button>
                    <p>Only jpg/jpeg, png, and webp files are accepted.</p>
                </div>
            </section>

            <section>
                <h2>Maintenance</h2>

                <div>
                    <label for="maintenance-enabled">Maintenance mode</label>
                    <select id="maintenance-enabled" name="maintenance_enabled">
                        <option value="0">Off</option>
                        <option value="1">On</option>
                    </select>
                </div>

                <div>
                    <label for="maintenance-message">Maintenance message</label>
                    <textarea id="maintenance-message" name="maintenance_message" rows="4"></textarea>
                </div>
            </section>
        </form>
    </main>
</body>
</html>
