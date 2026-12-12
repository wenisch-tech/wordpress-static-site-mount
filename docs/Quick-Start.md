---
title: Quick start
description: Mount a small static site in ten minutes and deploy it with a single request.
---

# Quick start

This walks through the smallest useful setup: one mount, one deploy, with `curl`. It works for any static folder that has an `index.html`.

## 1. Create an Application Password

In wp-admin open **Users, Profile** of an administrator and add an Application Password under *Application Passwords*. Keep the generated value; it is shown once. The examples use these variables:

```bash
export WP_URL=https://example.com
export WP_USER=deploy-bot
export WP_APP_PASSWORD='abcd efgh ijkl mnop qrst uvwx'
```

## 2. Create a mount

A mount ties a **name** to a **URL prefix**. This one publishes at `https://example.com/docs/my-project/` and treats the site as plain HTML:

```bash
curl -fsS -u "$WP_USER:$WP_APP_PASSWORD" -X PUT \
  -H 'Content-Type: application/json' \
  -d '{"prefix":"docs/my-project","preset":"generic"}' \
  "$WP_URL/wp-json/stasimo/v1/mounts/my-project"
```

You can do the same under **Static Sites, Mounts, Add mount**.

## 3. Deploy

```bash
cd build && zip -qr ../build.zip . && cd ..
curl -fsS -u "$WP_USER:$WP_APP_PASSWORD" \
  -F "file=@build.zip" \
  "$WP_URL/wp-json/stasimo/v1/mounts/my-project/deploy"
```

The reply lists how many files and pages were deployed. The live build is switched atomically; an invalid zip leaves the previous build in place.

## 4. Look at it

Open `https://example.com/docs/my-project/`. The page appears inside your theme's header and footer. In **Static Sites, Mounts** the mount shows its page count and the time of the last index.

## What next

- A JavaScript-based site (Docusaurus, MkDocs Material): follow the [Docusaurus](./Guides/Docusaurus.md) or [MkDocs Material](./Guides/MkDocs-Material.md) guide. They need the build's base URL set and the mount set to *Trusted*.
- Automate it: the [GitHub Action](./Deploying/GitHub-Action.md) does steps 2 and 3 in one workflow step.
- Make it look right: [Theme integration](./Configuration/Theme-Integration.md).
