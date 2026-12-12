---
title: Mount settings
description: Every setting of a mount, in wp-admin and over the REST API.
---

# Mount settings

A **mount** publishes one folder of static HTML at one URL. Mounts are managed under **Static Sites, Mounts** in wp-admin, over the [REST API](../Deploying/REST-API.md) or with [WP-CLI](../Deploying/WP-CLI.md).

| Setting | Meaning |
|---|---|
| Name | Short name of the mount: lowercase letters, digits and hyphens. It cannot be changed later. |
| URL prefix | Where the site appears, e.g. `docs/my-project`. It **must match the build's base URL**. |
| Type | A preset for a known generator (Docusaurus, MkDocs Material) or *Generic static site*. It decides which parts of the generator's page are hidden. See [Hooks and presets](../Hooks-And-Presets.md). |
| Page content | *Filtered* (default) or *Trusted*, see [Page content](./Page-Content.md). Changing it needs the same capabilities as deploying. |
| Storage | The uploads folder (default), or *Store in database* for the code files, see [Storage](./Storage.md). Applies from the next deploy. |
| Hide elements | Extra CSS selectors to hide. Safe for JavaScript apps, because the markup stays in the page. |
| Remove elements | Simple selectors (`tag`, `#id`, `.class`, separated by spaces) removed on the server. |
| Space for a fixed header | Pixels of padding for a fixed theme header, see [Theme integration](./Theme-Integration.md). |
| Light/dark key | `localStorage` key of the theme's light/dark choice, so the mounted site follows it. |
| Title suffix | Appended to every page title, for example ` | Docs`. |
| Sitemap, noindex | List the pages in the sitemap, or ask search engines to skip the mount. |

A **disabled** mount is not routed and not in the sitemap; it returns a normal 404. Its files and settings stay, so you can enable it again.

## URL prefix rules

- Letters, digits, `-`, `_` and `/` only; leading and trailing slashes are ignored.
- The first segment must not be one WordPress uses itself (`wp-admin`, `wp-content`, `wp-includes` and similar).
- It must not be the same as, or nested inside or around, another mount's prefix, and it must not be the path of an existing WordPress page. The admin screen and the REST API tell you which one collides.

## Hide or remove?

Use **Hide** for JavaScript apps: the generator's scripts expect the original markup to be there, so it is hidden with CSS and left in place. Use **Remove** for plain HTML, where the markup can simply be dropped on the server.
