---
title: Docusaurus
description: Build a Docusaurus site for a sub-path and mount it with Stasimo.
---

# Docusaurus

Docusaurus embeds its base path in the JavaScript bundles, and Stasimo does not rewrite URLs inside them. The build must therefore be made **for the mount's URL**.

## 1. Build with the right base URL

Set `url` and `baseUrl` in `docusaurus.config.js`. Reading them from the environment keeps one config for local work, GitHub Pages and the mount:

```js title="docusaurus.config.js"
const config = {
  url: process.env.DOCS_URL || 'https://example.com',
  baseUrl: process.env.DOCS_BASE_URL || '/',
  trailingSlash: true,
  // ...
};
```

Build for the mount:

```bash
DOCS_URL=https://example.com DOCS_BASE_URL=/docs/my-project/ npm run build
```

`trailingSlash: true` makes every page a `folder/index.html`, which maps cleanly to URLs.

## 2. Create the mount

| Setting | Value |
|---|---|
| URL prefix | `docs/my-project` (the same path as `baseUrl`, without the slashes at the ends) |
| Type | Docusaurus |
| Page content | **Trusted**: search, theme toggle and mobile menu need the site's JavaScript |
| Space for a fixed header | the height in pixels of your theme's fixed header, if it has one |
| Light/dark key | the `localStorage` key your theme uses, so the docs follow the site's colour mode |

The Docusaurus preset hides `nav.navbar` and `footer.footer`, because your theme provides the navigation, and aligns the sticky sidebar with the theme header. Set the mount from the command line:

```bash
wp stasimo add my-project --prefix=docs/my-project --preset=docusaurus \
  --header-offset=61 --host-theme-key=my-theme-mode --trusted
```

## 3. Deploy

Zip the contents of `build/` and send them to the mount (see [Deploying](../Deploying/Overview.md)), or use the [GitHub Action](../Deploying/GitHub-Action.md):

```yaml
- uses: wenisch-tech/stasimo-deploy-action@v1
  with:
    url: ${{ vars.WP_URL }}
    user: ${{ secrets.WP_USER }}
    app-password: ${{ secrets.WP_APP_PASSWORD }}
    mount: my-project
    path: build
    prefix: docs/my-project
    preset: docusaurus
    trusted: 'true'
```

## Good to know

- Docusaurus' own search (for example `docusaurus-search-local`) works in a Trusted mount. The search box sits in the navbar; keep it visible by hiding only the parts you do not need, see [Theme integration](../Configuration/Theme-Integration.md).
- Broken links fail the Docusaurus build (`onBrokenLinks: 'throw'`), which is what you want before a deploy.
- A version dropdown inside a hidden navbar is hidden with it.
