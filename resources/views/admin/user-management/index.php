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
        <input type="hidden" id="csrf-token" value="<?= $this->helper->escape($data['csrf_token'] ?? '') ?>">

        <form id="form" method="get" action="/api/users/filter">
            <div>
                <label for="query">Search</label>
                <input type="search" id="query" name="q">
            </div>

            <div>
                <label for="role">Role</label>
                <select id="role" name="role">
                    <option value="all" selected>All roles</option>
                    <option value="admin">Admin</option>
                    <option value="superadmin">Superadmin</option>
                </select>
            </div>

            <div>
                <label for="status">Status</label>
                <select id="status" name="status">
                    <option value="all" selected>All statuses</option>
                    <option value="active">Active</option>
                    <option value="inactive">Inactive</option>
                </select>
            </div>

            <div>
                <label for="sort">Sort by</label>
                <select id="sort" name="sort">
                    <option value="added_desc" selected>Added (newest first)</option>
                    <option value="added_asc">Added (oldest first)</option>
                    <option value="username_asc">Username (A–Z)</option>
                    <option value="username_desc">Username (Z–A)</option>
                </select>
            </div>

            <button type="submit" id="search-btn">Search</button>
            <button type="button" id="create-btn">Create User</button>
        </form>


        <table>
            <caption>Results</caption>
            <thead>
                <tr>
                    <th scope="col">Username</th>
                    <th scope="col">Email</th>
                    <th scope="col">Role</th>
                    <th scope="col">Last Login</th>
                    <th scope="col">Actions</th>
                </tr>
            </thead>
            <tbody id="table-body">
                <tr>
                    <td colspan="5">Loading users...</td>
                </tr>
            </tbody>
        </table>

        <template id="row-actions">
            <div>
                <button type="button" data-preview>Preview</button>
                <button type="button" data-edit>Edit</button>
                <button type="button" data-activate hidden>Activate</button>
                <button type="button" data-deactivate hidden>Deactivate</button>
            </div>
        </template>

        <dialog id="preview">
            <h2>User Details</h2>

            <form method="dialog">
                <button type="submit" autofocus>Close</button>
            </form>

            <dl id="preview-details"></dl>
        </dialog>

        <nav>
            <form id="pagination-form">
                <button type="button" id="previous-page-btn" disabled>Previous</button>

                <label for="page">Page</label>
                <input type="number" id="page" name="page" min="1" value="1" required>
                <button type="submit" id="go-to-page-btn" disabled>Go</button>

                <button type="button" id="next-page-btn" disabled>Next</button>

                <span id="page-info" role="status"></span>
            </form>
        </nav>
    </main>
</body>
</html>
