---
title: WP-CLI
description: Manage mounts and deploy builds from the command line with wp stasimo.
---

# WP-CLI

The plugin registers the command `wp stasimo`. Run it on the server, as the user that owns the WordPress files.

## Commands

### `wp stasimo list`

Lists mounts with their URL, current build and page count.

### `wp stasimo add <name>`

Creates or updates a mount.

```bash
wp stasimo add my-project --prefix=docs/my-project --preset=docusaurus \
  --header-offset=61 --host-theme-key=my-theme-mode --trusted
```

| Option | Meaning |
|---|---|
| `--prefix=<prefix>` | URL prefix, e.g. `docs/my-project`. Required. |
| `--preset=<preset>` | `docusaurus` (default), `mkdocs-material` or `generic`. |
| `--header-offset=<px>` | Space for a fixed theme header. |
| `--host-theme-key=<key>` | `localStorage` key of the theme's light/dark choice. |
| `--trusted` | Run the site's own JavaScript (needed for Docusaurus and MkDocs Material). Without it the pages are filtered. |
| `--store-db` | Store the build's code in the database instead of the uploads folder. Applies from the next deploy. |

### `wp stasimo deploy <name> <path>`

Replaces the mount's files with a zip file **or a folder**:

```bash
wp stasimo deploy my-project ./build
wp stasimo deploy my-project ./build.zip
```

### `wp stasimo reindex [<name>]`

Rebuilds the page index of one mount, or of all mounts when no name is given.
