---
title: SEO and sitemap
description: Which tags the plugin writes for mounted pages, and how the sitemap works.
---

# SEO and sitemap

Mounted pages are served through WordPress, so the plugin writes the head itself.

## Tags

For every page it prints:

- the **title** (with the mount's *Title suffix* if set) and the **meta description**, read from the page when it is indexed,
- the **canonical URL**,
- **Open Graph** and **Twitter** tags,
- `noindex, follow` when the mount is set to noindex, when the page asks for it, or when the response is not a 200 (for example a missing page).

The filters [`stasimo_title` and `stasimo_description`](../Hooks-And-Presets.md) let you change the title and description per page.

## Yoast SEO

If Yoast SEO is active, its tags are switched off on mounted pages so nothing is duplicated. Other SEO plugins may still print their own tags; check a page's source after the first deploy.

## Sitemap

All indexed pages go into **`/stasimo-pages.xml`**. The plugin adds it to

- Yoast SEO's sitemap index,
- `robots.txt`.

Pages that ask for `noindex`, and every page of a mount with *noindex* or without *Sitemap* ticked, are left out. A disabled mount drops out of the sitemap as well.

After the first deploy, add the sitemap to Google Search Console and Bing Webmaster Tools (or rely on the index entry in your Yoast sitemap).

## Index and re-index

Titles, descriptions and robots hints are collected on every deploy. If files changed by other means, press **Re-index** on the mount's page, run `wp stasimo reindex`, or call the [re-index endpoint](../Deploying/REST-API.md#re-index).
