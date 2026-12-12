---
title: Plain HTML and other generators
description: Mount hand-written HTML, Hugo, Jekyll or any other static output.
---

# Plain HTML and other generators

Anything that produces a folder with an `index.html` can be mounted: hand-written pages, a landing page, an exported report, Hugo, Jekyll, Eleventy and so on.

## Choose Generic static site

The **Generic static site (plain HTML)** type does not assume anything about the generator. It does not hide or remove anything by default; you tell it what to take out. (Whether the site's JavaScript runs is a separate setting, [Page content](../Configuration/Page-Content.md).)

- **Remove elements** removes simple selectors (`tag`, `#id`, `.class`, separated by spaces) on the server, before the page is shown. Use it for the generator's own header and footer, for example `header.site-header, footer.site-footer`.
- **Hide elements** hides extra selectors with CSS instead. Use it for JavaScript apps that expect the markup to exist.

```bash
curl -fsS -u "$WP_USER:$WP_APP_PASSWORD" -X PUT \
  -H 'Content-Type: application/json' \
  -d '{"prefix":"handbook","preset":"generic","remove":"header.site-header, footer.site-footer"}' \
  "$WP_URL/wp-json/stasimo/v1/mounts/handbook"
```

## Links and assets

Hand-written HTML with **relative links** needs nothing special. Generators that write absolute paths (`/css/site.css`) need their base URL set to the mount's prefix, for example in Hugo `baseURL = "https://example.com/handbook/"`.

## Filtered by default

A generic mount is *Filtered*: scripts, forms, frames and event handler attributes are removed, and what is left (text, images, tables, simple SVG) is shown inside your theme. The page's stylesheets and inline styles are kept. That is enough for most hand-written pages and reports. If a page really needs its JavaScript, switch the mount to *Trusted*, but only for sites you built yourself, see [Page content](../Configuration/Page-Content.md).

## Many mounts, one preset

If you have several sites that need the same selectors, add your own type with the [`stasimo_presets` filter](../Hooks-And-Presets.md).
