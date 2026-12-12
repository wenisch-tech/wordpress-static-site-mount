---
title: Overview
description: How a deploy works, what a build zip must contain and what the plugin refuses.
---

# Deploying

A **deploy** replaces the live files of a mount with a new build. You can trigger it three ways, all doing the same thing:

| Way | Use it for |
|---|---|
| [GitHub Action](./GitHub-Action.md) | CI on GitHub: build, zip and deploy in one workflow step |
| [REST API](./REST-API.md) | any other CI, or `curl` from your machine |
| [WP-CLI](./WP-CLI.md) | on the server itself, with a zip or a folder |

## What happens on a deploy

1. The zip is checked: file types, names, paths, sizes and the presence of a top-level `index.html`.
2. The files are written as a **new build**, next to the live one.
3. Every HTML page is indexed (title, description, canonical URL, robots hint) for the sitemap.
4. The mount switches to the new build in one step, and the previous build is removed.

If any check fails, nothing is switched and the live site keeps serving the previous build. Only one deploy per mount runs at a time; a second one gets an HTTP 409 (`stasimo_busy`).

## What the zip must contain

- The files can be at the **top level** of the zip or inside **one folder**.
- A top-level **`index.html`** is required.
- Only [allowed file types](../Security.md#allowed-file-types) are accepted. Executable types such as `.php` refuse the whole deploy.
- Names that look executable (`shell.php.png`), paths with `..` and absolute paths are refused.
- At most **50,000 files** and **512 MB unpacked**.

:::tip
Build with the mount's base URL. JavaScript bundles embed their base path and Stasimo does not rewrite them. See the [guides](../Guides/Docusaurus.md).
:::

## Authentication

REST requests use an **Application Password** of an administrator, sent as HTTP Basic authentication. The account needs `manage_options` and `unfiltered_html`; see [Security](../Security.md). Your normal login password is not accepted by the REST API.

## Deploying more than once

A deploy is idempotent: deploying the same zip again produces the same site. Removing a page from your docs removes it from the site on the next deploy, because the whole build is replaced.
