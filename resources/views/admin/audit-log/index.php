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
        <form id="form" method="get" action="/api/audit/filter">
            <div>
                <label for="query">Search</label>
                <input type="search" id="query" name="q">
            </div>

            <div>
                <label for="action">Action</label>
                <select id="action" name="action">
                    <option value="all" selected>All actions</option>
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

                <label for="to">To</label>
                <input type="date" id="to" name="to">
            </div>

            <button type="submit" id="search-btn">Search</button>
        </form>

        <table>
            <caption>Results</caption>
            <thead>
                <tr>
                    <th scope="col">Action</th>
                    <th scope="col">Description</th>
                    <th scope="col">Entity Type</th>
                    <th scope="col">Actor</th>
                    <th scope="col">Date and Time</th>
                    <th scope="col">Actions</th>
                </tr>
            </thead>
            <tbody id="table-body">
                <tr>
                    <td colspan="6">Loading audit logs...</td>
                </tr>
            </tbody>
        </table>

        <template id="row-actions">
            <div>
                <button type="button" data-preview>Preview</button>
            </div>
        </template>

        <dialog id="preview">
            <h2>Audit Log Details</h2>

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
