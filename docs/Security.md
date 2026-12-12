---
title: Security
description: The security model of Stasimo - Filtered and Trusted mounts, capabilities, file validation and what is public.
---

# Security

## Trust model

A mount is **Filtered** by default: pages are passed through `wp_kses()` and their head is rebuilt from stylesheet links and styles only. An uploaded build cannot add script to your site.

A **Trusted** mount serves the build as it is: HTML and JavaScript from your own domain. Whoever can deploy to it can run script on your site, so only trust builds you made yourself. See [Page content](./Configuration/Page-Content.md).

## Who can manage mounts

Managing mounts, trusted or not, needs both **`manage_options`** and **`unfiltered_html`**. That is the same trust WordPress gives to post content written by such a user.

- On multisite, site admins do not have `unfiltered_html`, so only **super admins** can use the plugin.
- For CI, use an Application Password of a **dedicated administrator** that you can revoke on its own. Treat the password like any deploy key: store it as a secret, never in the repository.

## What a deploy checks

- Only [allowed file types](#allowed-file-types) are accepted.
- Names that look executable (`shell.php.png`), paths with `..` and absolute paths are refused.
- Archives larger than **512 MB unpacked** or with more than **50,000 files** are refused.
- A deploy without a top-level `index.html` is refused.
- If any check fails, the live build stays as it was.

### Allowed file types

`html`, `htm`, `css`, `js`, `mjs`, `json`, `map`, `xml`, `txt`, `svg`, `png`, `jpg`, `jpeg`, `gif`, `webp`, `avif`, `ico`, `woff`, `woff2`, `ttf`, `otf`, `eot`, `webmanifest`, `pdf`, `mp4`, `webm`, `wasm`, `gz`.

Anything else, such as `php`, `htaccess` or `sh`, refuses the deploy. The list can be changed with the [`stasimo_mime_types` filter](./Hooks-And-Presets.md).

## What is public

- Mounted pages and assets are public, like any page of your site.
- In the default folder storage, the files are also **directly reachable** under `/wp-content/uploads/stasimo-static-site-mount/`, without the theme and without the Filtered treatment. Switch the mount to [Store in database](./Configuration/Storage.md) or block the folder in your web server.

## Privacy

The plugin makes no outgoing requests and stores no personal data.

## Report a vulnerability

Please report vulnerabilities as a [private security advisory](https://github.com/wenisch-tech/wordpress-stasimo-static-site-mount/security/advisories/new), not as a public issue.
