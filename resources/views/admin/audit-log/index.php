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
        <input type="hidden" id="user-id" value="<?= $this->helper->escape((string) $data['user']['id']) ?>">
        <form id="form" method="get">
            <div>
                <input type="search" id="query" name="q" placeholder="Search">

                <button type="submit" id="search-btn">[Search]</button>
            </div>

            <div>
                <div style="display: inline-block;">
                    <label for="action">Action</label>
                    <select id="action" name="action">
                        <option value="all" selected>All actions</option>
                    </select>
                </div>

                <div style="display: inline-block; margin-inline: 1.5rem;">
                    <label for="sort">Sort</label>
                    <select id="sort" name="sort">
                        <option value="added_desc" selected>Added (newest first)</option>
                        <option value="added_asc">Added (oldest first)</option>
                        <option value="action_asc">Action (A-Z)</option>
                        <option value="action_desc">Action (Z-A)</option>
                    </select>
                </div>

                <div style="display: inline-block;">
                    <input type="date" id="start_date" name="start_date">
                    <span>-</span>
                    <input type="date" id="end_date" name="end_date">
                </div>
            </div>
        </form>

        <table>
            <caption>
                <span style="display: flex; justify-content: space-between; align-items: center;">
                    <span>Result</span>
                    <span id="entries-count">- entries</span>
                </span>
            </caption>
            <thead>
                <tr>
                    <th scope="col">Action</th>
                    <th scope="col">Description</th>
                    <th scope="col">Actor</th>
                    <th scope="col">Date and Time</th>
                    <th scope="col">Actions</th>
                </tr>
            </thead>
            <tbody id="new-entries-notice" hidden>
                <tr>
                    <td colspan="5"><a id="new-entries-link" href="/admin/audit/"></a></td>
                </tr>
            </tbody>
            <tbody id="table-body">
                <tr>
                    <td id="table-message" colspan="5">Loading audit logs...</td>
                </tr>
            </tbody>
            <tfoot>
                <tr>
                    <td colspan="5">
                        <nav id="pagination">
                            <div>
                                <button type="button" id="previous-btn" disabled>[Previous]</button>
                                <button type="button" id="page-info" disabled>Page 0 of 0</button>
                                <button type="button" id="next-btn" disabled>[Next]</button>
                            </div>
                            <div id="page-numbers" style="display: flex; align-items: center; gap: 0.5rem; margin-top: 0.5rem;"></div>
                        </nav>
                    </td>
                </tr>
            </tfoot>
        </table>

        <template id="entry-actions-template">
            <div>
                <button type="button" data-details>[Details]</button>
            </div>
        </template>

        <dialog id="view-details-dialog">
            <h2>View Details</h2>

            <form method="dialog">
                <button type="submit" autofocus>[Close]</button>
            </form>

            <dl id="details"></dl>
        </dialog>
    </main>
</body>
