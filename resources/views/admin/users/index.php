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
                    <option value="all" selected>All roles</option>
                    <option value="admin">Admin</option>
                    <option value="superadmin">Superadmin</option>
                </select>
            </div>

            <div>
                <label for="sort">Sort By</label>
                <select id="sort" name="sort">
                    <option value="added_desc" selected>Added (newest first)</option>
                    <option value="added_asc">Added (oldest first)</option>
                    <option value="username_asc">Username (A–Z)</option>
                    <option value="username_desc">Username (Z–A)</option>
                </select>
            </div>

            <input type="hidden" name="page" value="1">

            <button type="submit" id="search-btn">Search</button>
        </form>

        <button type="button" id="create-btn">Create User</button>

        <table>
            <caption>Users</caption>
            <thead>
                <tr>
                    <th scope="col">Username</th>
                    <th scope="col">Email</th>
                    <th scope="col">Role</th>
                    <th scope="col">Last Login</th>
                </tr>
            </thead>
            <tbody id="table-body">
                <tr>
                    <td colspan="6">Loading users...</td>
                </tr>
            </tbody>
        </table>

        <div>
            <button type="button" id="previous-page" disabled>Previous</button>
            <span id="page-info">Page 1</span>
            <button type="button" id="next-page" disabled>Next</button>
        </div>
    </main>
</body>
</html>
