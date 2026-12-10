# Changelog

## 0.3.1
- A build is stored in `stasimo-static-site-mount/<mount>/<build>/` in the uploads directory, resolved with `wp_upload_dir()`.
- New per-mount option *Store in database* (`store_db` in the REST API, `--store-db` in WP-CLI): the code files of a build (HTML, JS, CSS, JSON, SVG, WASM ...) are stored in a database table (`{prefix}stasimo_files`) instead, and only media files are written to the uploads folder. A change applies from the next deploy.
- Removed the per-mount folder option and the `stasimo_base_dir` and `stasimo_allow_external_dirs` filters.
- Removing a mount deletes its build; deleting the plugin removes its table, options and build folder.
- No `.htaccess` or `index.php` is written anymore.

## 0.3.0
- First public release.
