---
title: Storage
description: Where builds are stored - the uploads folder or the database - and what that means for security.
---

# Storage

Every deploy writes a **new build** and switches the mount to it atomically. The previous build is pruned afterwards. Where the files of a build live depends on the mount's **Storage** setting.

## Uploads folder (default)

A build is written to `stasimo-static-site-mount/<mount>/<build>/` inside the WordPress uploads directory, resolved with `wp_upload_dir()`. The plugin writes no `.htaccess`, `index.php` or other helper files.

:::warning Files in the uploads directory are public
They can also be fetched directly, without the theme around them and without the *Filtered* treatment. For a filtered mount stored in the folder, this means its raw HTML and scripts can be opened under `/wp-content/uploads/stasimo-static-site-mount/`.

Either switch such a mount to **Store in database**, or block the folder in your web server:

```nginx
location ^~ /wp-content/uploads/stasimo-static-site-mount/ { deny all; }
```
:::

## Store in database

With *Store in database* switched on, the **code files** of the mount's builds (HTML, JavaScript, CSS, JSON, SVG, WebAssembly and other non-media types) are stored in the table `{prefix}stasimo_files` and are never written to the filesystem. Only **media files** (images, fonts, PDF, video, plain text) go to the folder above.

- A single code file can then be at most **16 MB**, and less if the database's `max_allowed_packet` is smaller. A bigger file refuses the deploy.
- Changing the option applies from the **next deploy**; the live build keeps working until then.
- The table is created on the first request after the plugin starts.

| | Uploads folder | Database |
|---|---|---|
| Code files | files in uploads | rows in `{prefix}stasimo_files` |
| Media files | files in uploads | files in uploads |
| Direct access to raw HTML/JS | possible (unless blocked) | not possible |
| Code file size limit | none per file | 16 MB (or less) |
| Backups | file backup | database backup |

## Switching

```bash
wp stasimo add my-project --prefix=docs/my-project --store-db
```

Or send `"store_db": true` in the REST `PUT`. Then deploy once more.
