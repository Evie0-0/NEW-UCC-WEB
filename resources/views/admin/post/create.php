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
        <form id="form" method="post" enctype="multipart/form-data">
            <div>
                <label for="title">Title</label>
                <input type="text" name="title" maxlength="200" required>
            </div>

            <div>
                <label for="slug">Slug</label>
                <input type="text" name="slug" readonly>
            </div>

            <div>
                <span>Excerpt</span>
                <div id="excerpt"></div>
                <input type="hidden" name="excerpt">
            </div>

            <div>
                <span>Content</span>
                <div id="content"></div>
                <input type="hidden" name="content">
            </div>

            <div>
                <label for="featured_image">Featured Images</label>
                <input type="file" name="featured_image[]" accept="image/jpeg,image/png,image/webp,image/gif" multiple>
            </div>

            <button type="button" id="open_image_manager">Open Image Manager</button>

            <div>
                <label for="category_id">Category</label>
                <select name="category">
                    <option value="1">University News</option>
                    <option value="2">Student Life</option>
                    <option value="3">Community and Extension Services</option>
                    <option value="4">Admission</option>
                    <option value="5">Alumni</option>
                    <option value="6">Careers</option>
                </select>
            </div>

            <div>
                <label for="status">Status</label>
                <select name="status">
                    <option value="draft" selected>Draft</option>
                    <option value="published">Published</option>
                </select>
            </div>

            <div>
                <label for="published_at">Publish Date and Time</label>
                <input type="datetime-local" name="published_at">
            </div>

            <div>
                <label for="expires_at">Expiration Date and Time</label>
                <input type="datetime-local" name="expires_at">
            </div>

            <button type="button" id="preview">Preview</button>
            <button type="submit">Create</button>
        </form>
    </main>
</body>
</html>
