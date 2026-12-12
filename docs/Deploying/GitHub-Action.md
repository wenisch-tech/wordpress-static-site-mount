---
title: GitHub Action
description: Deploy a build to a Stasimo mount from GitHub Actions with wenisch-tech/stasimo-deploy-action.
---

# GitHub Action

[`wenisch-tech/stasimo-deploy-action`](https://github.com/wenisch-tech/stasimo-deploy-action) zips a build folder and deploys it to a mount. It can also create or update the mount first. Your own workflow does the build, because that differs per generator and needs the mount's URL as base path.

## Set up the secrets

In the repository (or organisation) settings under *Secrets and variables, Actions* add:

| Name | Value |
|---|---|
| `WP_URL` | `https://example.com`, no trailing slash |
| `WP_USER` | an administrator's user name |
| `WP_APP_PASSWORD` | an Application Password of that user |

`WP_URL` is not secret. You may store it as a repository *variable* and read it as `vars.WP_URL` instead of `secrets.WP_URL`.

## Docusaurus example

```yaml title=".github/workflows/docs.yml"
name: docs
on:
  push:
    branches: [main]
    paths: ['docs/**', 'docs-site/**']
  workflow_dispatch:

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with: { node-version: 22, cache: npm, cache-dependency-path: docs-site/package-lock.json }

      - name: Build with the mount's base URL
        working-directory: docs-site
        env:
          DOCS_URL: ${{ secrets.WP_URL }}
          DOCS_BASE_URL: /docs/my-project/
        run: |
          npm ci
          npm run build

      - uses: wenisch-tech/stasimo-deploy-action@v1
        with:
          url: ${{ secrets.WP_URL }}
          user: ${{ secrets.WP_USER }}
          app-password: ${{ secrets.WP_APP_PASSWORD }}
          mount: my-project
          path: docs-site/build
          prefix: docs/my-project
          preset: docusaurus
          trusted: 'true'
```

## MkDocs example

```yaml
      - run: pip install mkdocs mkdocs-material
      - run: mkdocs build --strict
        env:
          SITE_URL: ${{ secrets.WP_URL }}/docs/my-project/

      - uses: wenisch-tech/stasimo-deploy-action@v1
        with:
          url: ${{ secrets.WP_URL }}
          user: ${{ secrets.WP_USER }}
          app-password: ${{ secrets.WP_APP_PASSWORD }}
          mount: my-project
          path: site
          prefix: docs/my-project
          preset: mkdocs-material
          trusted: 'true'
```

## Inputs

| Input | Required | Default | Description |
|---|---|---|---|
| `url` | yes | | Base URL of the WordPress site (https). |
| `user` | yes | | WordPress administrator user name. |
| `app-password` | yes | | Application Password of that user. |
| `mount` | yes | | Mount name: lowercase letters, digits and hyphens. |
| `path` | yes | | Built site folder; must contain `index.html`. |
| `prefix` | no | | URL prefix. If set, the mount is created or updated before the deploy. Without it, existing mount settings stay untouched. |
| `preset` | no | `docusaurus` | With `prefix`: `docusaurus`, `mkdocs-material` or `generic`. |
| `trusted` | no | `false` | With `prefix`: let the pages run their JavaScript. |
| `header-offset` | no | `0` | With `prefix`: height in px of the theme's fixed header. |
| `host-theme-key` | no | | With `prefix`: `localStorage` key of the theme's light/dark choice. |
| `config` | no | `{}` | With `prefix`: extra mount settings as a JSON object. |

The action's output `url` is the public URL of the mount.

## Create the mount once, or on every run?

With `prefix` set, the action sends **all** mount settings on every run, because the plugin's `PUT` resets omitted settings to their defaults. Settings you changed by hand in wp-admin are then overwritten. If you prefer to manage the mount in wp-admin, create it once and leave `prefix` out; the action then only deploys.

## Errors

The action prints the HTTP status and the plugin's message when a request fails. The most common ones are in [Troubleshooting](../Troubleshooting.md).
