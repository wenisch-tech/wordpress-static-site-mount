---
title: Troubleshooting
description: Fixes for the most common problems when deploying and displaying a mounted site.
---

# Troubleshooting

## Deploying

### The deploy fails with 401 {#the-deploy-fails-with-401}

The REST API does not accept your login password. Use an **Application Password** (Users, Profile, Application Passwords) and send it as HTTP Basic authentication.

### The deploy fails with 403 `rest_forbidden` {#the-deploy-fails-with-403}

WordPress recognised the user but it may not use the API. The account needs both `manage_options` and `unfiltered_html`, which in practice means an **Administrator** (on multisite: a super admin). Check the role of the user the Application Password belongs to.

### The deploy fails with 404 `stasimo_unknown`

The mount does not exist yet. Create it first (`PUT .../mounts/<name>`, `wp stasimo add`, or the *prefix* input of the GitHub Action).

### The deploy fails with 413 {#the-deploy-fails-with-413}

The zip is larger than PHP allows. Raise `upload_max_filesize` and `post_max_size` in `php.ini` (and `client_max_body_size` in nginx), or deploy with `wp stasimo deploy <name> <folder>` on the server. **Static Sites, About** shows the current limits.

### The deploy fails with 422

The zip was refused and the message says why: no top-level `index.html`, a file type that is not allowed (for example `.php`), an unsafe path, or too many or too large files. Fix the build and deploy again; the live site was not touched. With database storage, a code file above the limit (up to 16 MB, less if `max_allowed_packet` is smaller) also refuses the deploy.

### The deploy fails with 409 `stasimo_busy`

Another deploy for the same mount is running. Wait for it; a lock older than five minutes is released automatically.

## Display

### The page has no styling or the JavaScript does not load

The build was made with the wrong base URL. JavaScript bundles embed their base path and Stasimo does not rewrite URLs inside them. Rebuild with the mount's prefix as base URL (Docusaurus `baseUrl`, MkDocs `site_url`) and deploy again.

### Search, menus or the colour toggle do not work

The mount is *Filtered*, which removes scripts. Docusaurus and MkDocs Material need *Trusted*. See [Page content](./Configuration/Page-Content.md).

### The header covers the top of the page, or the sidebar is misplaced

Set **Space for a fixed header** to your theme header's height in pixels. See [Theme integration](./Configuration/Theme-Integration.md).

### The mounted site ignores the dark mode switch

Enter the `localStorage` key your theme uses as **Light/dark key**. The value `dark` means dark mode. See [Theme integration](./Configuration/Theme-Integration.md#light-and-dark-mode).

### Headings, buttons or fonts look different from the rest of the site

The static site's CSS and your theme's CSS share one page. Scope overrides with `.stasimo-host` and `.stasimo-page`, see [Theme integration](./Configuration/Theme-Integration.md#css-collisions).

### The page appears without the theme's header and footer

The active theme is a classic theme. Supply the markup with the `stasimo_header_html` and `stasimo_footer_html` filters, see [Hooks and presets](./Hooks-And-Presets.md).

### A mount returns 404

Check that the mount is **enabled**, that pretty permalinks are on, and that a deploy has happened. If you changed permalinks recently, save them again under Settings, Permalinks.

### Tags are duplicated in the page head

Yoast SEO is handled automatically. Other SEO plugins may print their own tags; turn them off for the mount's URLs.

## Limitations

- The static site's CSS and your theme's CSS share one page and can collide.
- Search boxes or version menus that live in a navbar that gets hidden are hidden with it. Keep the navbar and hide only parts of it if you need them.
- One server only. There is no CDN purge (use the `stasimo_deployed` action to purge your cache), and multisite is only lightly tested.
- JavaScript bundles are not rewritten, so the build needs the right base URL.
