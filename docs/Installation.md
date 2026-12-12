---
title: Installation
description: Install and activate Stasimo - Static Site Mount, and check that your site meets the requirements.
---

# Installation

## Requirements

| | |
|---|---|
| WordPress | 5.9 or newer |
| PHP | 7.4 or newer, with the **zip** extension (without it you can still copy files in and press *Re-index*, but you cannot deploy a zip) |
| Permalinks | pretty permalinks (anything but "Plain") |
| Theme | a **block theme**; the theme's header and footer template parts wrap the mounted pages |

## Install

**Recommended: from the WordPress plugin directory.**

1. In wp-admin open **Plugins, Add New** and search for **Stasimo**, or open the [plugin page on WordPress.org](https://wordpress.org/plugins/stasimo-static-site-mount/).
2. Click **Install Now**, then **Activate**. Updates then arrive through wp-admin like for any other plugin.
3. A new top-level menu **Static Sites** appears with two pages: **Mounts** and **About**.

**Optional: from GitHub.** Download `stasimo-static-site-mount-<version>.zip` from the [releases page](https://github.com/wenisch-tech/wordpress-stasimo-static-site-mount/releases) and upload it under **Plugins, Add New, Upload Plugin**.

Alternatively copy the plugin folder to `wp-content/plugins/stasimo-static-site-mount/` and activate it.

## Check your environment

Open **Static Sites, About**. The *Environment check* lists PHP version, zip support, block theme, pretty permalinks, the storage folder, the upload limits and whether an SEO plugin was detected. Fix anything marked as a problem before you deploy.

The upload limit matters: a zip larger than `upload_max_filesize` or `post_max_size` cannot be deployed over REST. See [Troubleshooting](./Troubleshooting.md#the-deploy-fails-with-413) if you hit it.

## Who may use it

Managing mounts and deploying needs both capabilities `manage_options` and `unfiltered_html`. On a single site that means an Administrator. On multisite, site admins do not have `unfiltered_html`, so only super admins can use the plugin. For CI, create an [Application Password](https://wordpress.org/documentation/article/application-passwords/) for a dedicated administrator account (Users, Profile, Application Passwords). The reasons are in [Security](./Security.md).

## Update and uninstall

Update by uploading the new version over the old one or replacing the folder. Mounts and settings are stored in `stasimo_*` options and carry over.

:::caution
Deleting the plugin in wp-admin runs its `uninstall.php`, which removes the stored mounts, settings and (for database storage) the stored files. Deactivate it instead if you only want to pause it.
:::
