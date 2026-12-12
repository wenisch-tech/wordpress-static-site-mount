---
title: Theme integration
description: Make a mounted site fit your theme - header offset, light/dark mode, hidden elements and CSS collisions.
---

# Theme integration

Stasimo prints the page inside a wrapper with the class `stasimo-host`, between your block theme's `header` and `footer` template parts. The page's `<body>` gets the class `stasimo-page`. These two classes are your hooks for styling.

## Hide the generator's own chrome

The generator's navbar and footer are replaced by your theme's. The **type** of the mount decides what is hidden:

| Type | Hidden |
|---|---|
| Docusaurus | `nav.navbar`, `footer.footer` |
| MkDocs Material | `.md-footer-meta` only; Material's header bar stays under the theme header because it carries search and the mobile menu button |
| Generic | nothing |

Add more with **Hide elements** (CSS selectors, hidden with `display:none`, markup stays) or **Remove elements** (simple selectors dropped on the server).

## Space for a fixed header

If your theme's header stays fixed at the top, the mounted page's own sticky elements (sidebar, header bar) would slide under it. Set **Space for a fixed header** to the header's height in pixels. The plugin then:

- adds that padding above the mounted content,
- moves the generator's sticky elements down by the same amount (Docusaurus: `--ifm-navbar-height`; MkDocs Material: header and sidebars).

Open a page, scroll, and adjust the number until nothing overlaps. If the header is not fixed, leave it at `0`.

## Light and dark mode

If your theme has a light/dark switch that stores its choice in `localStorage`, enter that key as **Light/dark key**. The mount then follows it: the value `dark` means dark mode, anything else means light.

- **Docusaurus:** the page's `data-theme` is set from your key, and later changes of `data-theme` are mirrored to Docusaurus' own `theme` key.
- **MkDocs Material:** `data-md-color-scheme` on the body switches between `slate` and `default`, and follows `data-theme` changes on the document.

Without a key, the mounted site uses its own light/dark logic.

## CSS collisions

The static site's CSS and your theme's CSS end up on one page and can collide (headings, buttons, fonts, box sizing). Check a few pages after the first deploy. Two tools help:

- Scope your overrides to the wrapper: `.stasimo-host h2 { ... }` styles only the theme's header and footer inside a mounted page, while `.stasimo-page` targets everything on a mounted page.
- The filter [`stasimo_host_css`](../Hooks-And-Presets.md) lets a theme or plugin change the baseline CSS applied to `.stasimo-host` (by default font size 16px, line height 1.5, weight 400 and left-aligned text).

## Classic themes

With a classic (non-block) theme the page is served **without header and footer**, because there are no template parts to print. Supply them with the filters `stasimo_header_html` and `stasimo_footer_html`, see [Hooks and presets](../Hooks-And-Presets.md).
