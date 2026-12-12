---
title: REST API
description: The stasimo/v1 REST endpoints for listing, configuring and deploying mounts.
---

# REST API

All routes live in the namespace `stasimo/v1` and need an authenticated user with `manage_options` and `unfiltered_html` (use an [Application Password](https://wordpress.org/documentation/article/application-passwords/) with HTTP Basic authentication).

| Endpoint | What it does |
|---|---|
| `GET /wp-json/stasimo/v1/mounts` | list mounts with page counts |
| `PUT /wp-json/stasimo/v1/mounts/<name>` | create or update a mount (JSON) |
| `POST /wp-json/stasimo/v1/mounts/<name>/deploy` | deploy a zip as the new live build and re-index |
| `POST /wp-json/stasimo/v1/mounts/<name>/reindex` | rebuild the page index (titles, descriptions, sitemap) of the live build |

`<name>` is the mount's name: lowercase letters, digits and hyphens.

## List mounts

```bash
curl -fsS -u "$WP_USER:$WP_APP_PASSWORD" "$WP_URL/wp-json/stasimo/v1/mounts"
```

```json
{
  "my-project": {
    "prefix": "docs/my-project",
    "url": "https://example.com/docs/my-project/",
    "preset": "docusaurus",
    "enabled": true,
    "trusted": true,
    "store_db": false,
    "pages": 32,
    "indexed": "2026-12-12T12:19:27+00:00"
  }
}
```

## Create or update a mount

```bash
curl -fsS -u "$WP_USER:$WP_APP_PASSWORD" -X PUT \
  -H 'Content-Type: application/json' \
  -d '{"prefix":"docs/my-project","preset":"docusaurus","header_offset":61,"host_theme_key":"my-theme-mode","trusted":true}' \
  "$WP_URL/wp-json/stasimo/v1/mounts/my-project"
```

| Field | Type | Meaning |
|---|---|---|
| `prefix` | string | URL prefix, e.g. `docs/my-project`. Required. |
| `preset` | string | `docusaurus`, `mkdocs-material` or `generic` (or a [preset you added](../Hooks-And-Presets.md)). |
| `header_offset` | integer | Pixels of space for a fixed theme header. |
| `host_theme_key` | string | `localStorage` key of the theme's light/dark choice. |
| `hide` | string | Extra CSS selectors to hide. |
| `remove` | string | Simple selectors removed on the server. |
| `title_suffix` | string | Appended to every page title. |
| `sitemap` | boolean | List the pages in the sitemap (default `true`). |
| `noindex` | boolean | Ask search engines to skip the mount (default `false`). |
| `trusted` | boolean | Run the site's own JavaScript. See [Page content](../Configuration/Page-Content.md). |
| `store_db` | boolean | Store the build's code in the database. See [Storage](../Configuration/Storage.md). |
| `enabled` | boolean | A disabled mount returns a normal 404 and leaves the sitemap. |

:::caution A PUT replaces the settings
Fields you leave out are reset to their defaults, with three exceptions: `enabled`, `trusted` and `store_db` keep their stored value if omitted. To change one setting, send all the others again, or edit the mount in wp-admin.
:::

A prefix that is reserved by WordPress (such as `wp-admin`, `wp-content` or `wp-includes`), that contains `..`, or that collides with another mount or an existing WordPress page is refused (HTTP 400 or 409).

## Deploy

Send the zip as the multipart field **`file`**. PHP then keeps the upload on disk instead of in memory, which is what you want for large sites:

```bash
cd build && zip -qr ../build.zip . && cd ..
curl -fsS -u "$WP_USER:$WP_APP_PASSWORD" \
  -F "file=@build.zip" \
  "$WP_URL/wp-json/stasimo/v1/mounts/my-project/deploy"
```

A raw request body containing the zip also works for small sites. A successful reply includes the number of files and pages and the mount's URL.

### Errors

| Status | Code | Meaning |
|---|---|---|
| 400 | `stasimo_empty` | No zip in the request: use the multipart field `file` or send the zip as the body. |
| 401 | | Wrong credentials. Use an Application Password, not the login password. |
| 403 | `rest_forbidden` | The user lacks `manage_options` or `unfiltered_html`. |
| 404 | `stasimo_unknown` | The mount does not exist yet. Create it with `PUT` first. |
| 409 | `stasimo_busy` | A deploy for this mount is already running (a stale lock is released after five minutes). |
| 413 | `stasimo_upload` | The upload exceeds PHP's `upload_max_filesize` or `post_max_size`. |
| 422 | `stasimo_*` | The zip was refused: no top-level `index.html`, a disallowed file type, an unsafe path or too many or too large files. The message says which. |

In every error case the live build stays as it was.

## Re-index

If files changed by other means (for example you copied files into the mount's folder), rebuild the page index without deploying:

```bash
curl -fsS -u "$WP_USER:$WP_APP_PASSWORD" -X POST \
  "$WP_URL/wp-json/stasimo/v1/mounts/my-project/reindex"
```
