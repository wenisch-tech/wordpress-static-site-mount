---
title: Page content
description: Filtered and Trusted mounts, and when to use which.
---

# Page content: Filtered or Trusted

What happens to the body of an uploaded page depends on the mount's **Page content** setting.

## Filtered (default)

The page goes through WordPress' `wp_kses()`. Scripts, styles, forms, frames and event handler attributes are removed, and what is left (text, images, tables, simple SVG) is shown inside your theme. The page's own stylesheets and inline styles are kept and printed through the WordPress style API.

The head is rebuilt from the page's stylesheet links and styles only, so an uploaded build **cannot add script to your site**.

That is enough for hand-written pages, reports and the static part of most generated sites. Docusaurus and MkDocs pages stay readable, they just lose their JavaScript: search, menus, tabs and the colour-mode toggle.

## Trusted

The page is printed as it is, and its JavaScript runs. This is what Docusaurus and MkDocs Material need.

:::danger Whoever can deploy to a Trusted mount can run script on your site
A Trusted mount serves HTML and JavaScript from your own domain. Trust only builds you made yourself, from sources you control.
:::

## Who can change it

Setting a mount to Trusted needs the same capabilities as deploying: both `manage_options` and `unfiltered_html`. WordPress gives that same trust to post content written by such a user. A user without `unfiltered_html` cannot switch a mount to Trusted or deploy to one.

## Comparison

| | Filtered | Trusted |
|---|---|---|
| Scripts in pages | removed | run |
| Forms and frames | removed | kept |
| Event handler attributes | removed | kept |
| Page head | rebuilt from stylesheets and styles | printed as it is |
| Docusaurus / MkDocs search and menus | do not work | work |
| Suited for | hand-written HTML, reports, simple exports | your own docs generators |

## Switching

In wp-admin, edit the mount and change *Page content*. Over REST send `"trusted": true` in the `PUT` body, and with WP-CLI pass `--trusted` to `wp stasimo add`. The change applies on the next page view; no redeploy is needed.
