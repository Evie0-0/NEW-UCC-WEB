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
        <form id="form" method="get">
            <div>
                <label for="query">Search</label>
                <input type="search" name="q">
            </div>

            <div>
                <label for="status">Status</label>
                <select name="status">
                    <option value="all" selected>All statuses</option>
                    <option value="published">Published</option>
                    <option value="draft">Draft</option>
                    <option value="scheduled">Scheduled</option>
                    <option value="expired">Expired</option>
                </select>
            </div>

            <div>
                <label for="sort">Sort by</label>
                <select name="sort">
                    <option value="created_desc" selected>Created (newest first)</option>
                    <option value="created_asc">Created (oldest first)</option>
                    <option value="title_asc">Title (A-Z)</option>
                    <option value="title_desc">Title (Z-A)</option>
                    <option value="published_desc">Published (newest first)</option>
                    <option value="published_asc">Published (oldest first)</option>
                    <option value="expires_asc">Expiration (earlier first)</option>
                    <option value="expires_desc">Expiration (latest first)</option>
                </select>
            </div>

            <div>
                <label for="from">From</label>
                <input type="date" name="from">

                <label for="to">To</label>
                <input type="date" name="to">
            </div>

            <button type="submit">Search</button>
        </form>

        <button type="button" id="create_btn">Create Post</button>
    </main>
</body>
</html>
