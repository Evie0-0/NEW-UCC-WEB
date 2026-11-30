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
                <input type="search" id="query" name="q">
            </div>

            <div>
                <label for="filter">Filter</label>
                <select id="filter" name="filter">
                    <option value="all" selected>All actions</option>

                    <?php foreach ($data['actions'] as $action): ?>
                        <?php $escapedActions = $this->helper->escape($action); ?>
                        <option value="<?= $escapedActions ?>"><?= $escapedActions ?></option>
                    <?php endforeach; ?>
                </select>
            </div>

            <div>
                <label for="sort">Sort By</label>
                <select id="sort" name="sort">
                    <option value="added_desc" selected>Added (newest first)</option>
                    <option value="added_asc">Added (oldest first)</option>
                </select>
            </div>

            <div>
                <label for="from">From</label>
                <input type="date" id="from" name="from">

                <label for="to">TO</label>
                <input type="date" id="to" name="to">
            </div>

            <button type="submit" id="search-btn">Search</button>
        </form>

        <table>
            <caption>Audit Log Entries</caption>
            <thead>
                <tr>
                    <th scope="col">Action</th>
                    <th scope="col">Description</th>
                    <th scope="col">Entity Type</th>
                    <th scope="col">Actor</th>
                    <th scope="col">Date and Time</th>
                </tr>
            </thead>
            <tbody id="table-body">
                <tr>
                    <td colspan="5">Loading...</td>
                </tr>
            </tbody>
        </table>
    </main>
</body>
