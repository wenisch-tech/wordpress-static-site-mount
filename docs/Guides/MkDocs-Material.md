---
title: MkDocs Material
description: Build a MkDocs Material site for a sub-path and mount it with Stasimo.
---

# MkDocs Material

MkDocs builds relative URLs for pages, but `site_url` still decides canonical links and the search index. Build with the mount's URL as `site_url`.

## 1. Build with the right `site_url`

```yaml title="mkdocs.yml"
site_url: !ENV [SITE_URL, 'https://example.com/docs/my-project/']
theme:
  name: material
```

```bash
SITE_URL=https://example.com/docs/my-project/ mkdocs build --strict
```

The output is in `site/`.

## 2. Create the mount

| Setting | Value |
|---|---|
| URL prefix | `docs/my-project` |
| Type | MkDocs Material |
| Page content | **Trusted**: Material's search and navigation need its JavaScript |
| Space for a fixed header | height in pixels of your theme's fixed header |

Unlike the Docusaurus preset, the MkDocs Material preset **keeps Material's own header** as a slim bar under the theme header, because it carries the search box and the mobile menu button. It hides only `.md-footer-meta`, moves the header and the sidebars down by the header offset, and switches `data-md-color-scheme` between `slate` (dark) and `default` (light) to follow your theme.

```bash
wp stasimo add my-project --prefix=docs/my-project --preset=mkdocs-material \
  --header-offset=61 --trusted
```

## 3. Deploy

```yaml
- uses: wenisch-tech/stasimo-deploy-action@v1
  with:
    url: ${{ vars.WP_URL }}
    user: ${{ secrets.WP_USER }}
    app-password: ${{ secrets.WP_APP_PASSWORD }}
    mount: my-project
    path: site
    prefix: docs/my-project
    preset: mkdocs-material
    trusted: 'true'
    header-offset: '61'
```

## Good to know

- `mkdocs build --strict` fails on broken links, including links from a page to files outside `docs/`. Link such files by their absolute URL (for example on GitHub).
- The search index `search/search_index.json` is served like any other deployed file.
