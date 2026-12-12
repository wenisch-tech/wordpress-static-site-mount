---
title: Introduction
description: Stasimo - Static Site Mount publishes a built static site inside your WordPress theme and deploys it from CI.
slug: /
---

# Stasimo - Static Site Mount

Stasimo is a WordPress plugin that mounts a folder of static HTML at a URL of your site and shows it **between your theme's header and footer**. The files can come from anywhere: a documentation generator such as Docusaurus, MkDocs or Hugo, a landing page, an exported report or HTML you wrote by hand.

It exists because project documentation usually ends up on a subdomain with its own look, its own menu and no connection to the main site's SEO. With Stasimo the build lives at something like `example.com/docs/my-project/`, looks like the rest of the site, and is updated by a single request from CI.

![Documentation served inside the site's theme](/img/theme-integration.png)

## How it works

```mermaid
flowchart LR
  A[Static site generator] -->|build| B[build folder]
  B -->|zip + REST request| C[Stasimo deploy endpoint]
  C -->|new build, switched atomically| D[(Mount)]
  E[Visitor] -->|/docs/my-project/guide/| F[WordPress]
  F --> D
  F -->|your theme's header and footer| G[Page in your theme]
```

1. **Build** your site with the mount's URL as its base path.
2. **Add a mount**: a name, a URL prefix and the kind of generator.
3. **Deploy** a zip through the REST API, WP-CLI or the [GitHub Action](./Deploying/GitHub-Action.md). The new build replaces the old one atomically and every page is indexed.
4. **Visitors get one site.** Pages are served through WordPress, wrapped in your block theme's header and footer, with title, description, canonical URL and sitemap entries written by the plugin.

## What you get

- **Theme integration.** The generator's own navbar and footer are hidden (JavaScript apps keep working) or removed (plain HTML), so the menu, branding and light/dark switch of your site stay in place.
- **SEO.** Title, meta description, canonical URL, Open Graph and Twitter tags for every page; Yoast SEO's duplicate tags are switched off for mounted pages. All pages go into `/stasimo-pages.xml`, which is added to Yoast's sitemap index and to `robots.txt`.
- **Safe by default.** A mount is *Filtered*: scripts, forms and frames are removed. Sites that need their JavaScript (Docusaurus and MkDocs Material search, menus, tabs) are switched to *Trusted* on purpose.
- **CI-friendly deploys.** One multipart request replaces the live build atomically. If it is refused, the live site stays as it was.
- **Good caching.** Assets are served with the right MIME type and `ETag`; fingerprinted files get a one-year `immutable` cache header.
- **No outgoing requests, no personal data.** The plugin only serves what you deploy.

## Where to go next

| I want to | Read |
|---|---|
| Install the plugin | [Installation](./Installation.md) |
| See it working in ten minutes | [Quick start](./Quick-Start.md) |
| Mount my Docusaurus or MkDocs docs | [Guides](./Guides/Docusaurus.md) |
| Deploy from GitHub Actions | [GitHub Action](./Deploying/GitHub-Action.md) |
| Understand Filtered and Trusted | [Page content](./Configuration/Page-Content.md) |
| Fix something that looks wrong | [Troubleshooting](./Troubleshooting.md) |

## Requirements

WordPress 5.9 or newer, PHP 7.4 or newer with the zip extension (needed for deploys), pretty permalinks and a **block theme**. With a classic theme the page is served without header and footer, unless you supply them through the [`stasimo_header_html` and `stasimo_footer_html` filters](./Hooks-And-Presets.md).

## Licence

GPL v2 or later, like WordPress. The source is at [github.com/wenisch-tech/wordpress-stasimo-static-site-mount](https://github.com/wenisch-tech/wordpress-stasimo-static-site-mount).
