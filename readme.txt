=== Stasimo - Static Site Mount ===
Contributors: jfwenisch
Tags: static site, documentation, docusaurus, mkdocs, seo
Requires at least: 5.9
Tested up to: 7.2
Requires PHP: 7.4
Stable tag: 0.3.0
License: GPLv2 or later
License URI: https://www.gnu.org/licenses/gpl-2.0.html

Mount a built static site (Docusaurus, MkDocs, Hugo, plain HTML) inside your theme, with SEO tags and a sitemap, and deploy it from CI.

== Description ==

Stasimo publishes a folder of static HTML at a URL of your WordPress site, for example documentation at `/docs/my-project/`. Pages are wrapped in your block theme's header and footer, so the menu, branding and light/dark switch stay consistent.

By default pages are filtered: scripts, forms, frames and event handlers are removed, the rest is shown in your theme. For sites that need their own JavaScript (Docusaurus, MkDocs) a mount can be switched to Trusted.

* Mount a folder at a URL prefix; assets are served with correct MIME types, ETag and long-lived caching for fingerprinted files.
* The generator's own navbar and footer are hidden (JavaScript apps keep working) or removed (plain HTML).
* Title, meta description, canonical URL, Open Graph and Twitter tags are written for every page; Yoast SEO's duplicate tags are suppressed for mounted pages.
* A sitemap for mounted pages is added to the Yoast sitemap index and robots.txt.
* Deploy from CI: upload a zip to a REST endpoint; the live build is switched atomically and re-indexed. WP-CLI commands included.
* Safe by default: pages are filtered, allow-listed file types only, no dotfiles, no path traversal, zip-slip checks. Optionally keep the code files of a build in the database instead of the uploads folder.

= Typical uses =

* Publish the product documentation of your software at `/docs/my-product/` on your company site, built from the same repository as the code.
* Keep several projects side by side, each with its own mount: `/docs/api/`, `/docs/handbook/`, `/docs/app/`.
* Serve a landing page or a campaign site made with a static generator without a second web server.

= How it works =

1. Build your static site with the mount prefix as its base URL.
2. Add a mount under Static Sites > Mounts (or with WP-CLI).
3. Deploy the zipped build with the REST API, WP-CLI or the GitHub Action. The new build goes live atomically and its pages are indexed.

Works with any generator that outputs HTML files. Presets for Docusaurus and MkDocs Material are included.

The full documentation, with guides for Docusaurus and MkDocs, the GitHub Action for CI, the REST API and troubleshooting, is at https://wenisch.tech/solutions/stasimo/docs/ .

== Installation ==

1. Upload the plugin and activate it.
2. Build your static site with the mount prefix as its base URL (Docusaurus: `baseUrl: '/docs/my-project/'`).
3. Go to Static Sites > Mounts and add a mount.
4. Deploy the build with the REST endpoint or WP-CLI.

== Frequently Asked Questions ==

= Does it work with classic themes? =
Pages are served, but the header and footer wrapper needs a block theme. Use the `stasimo_header_html` and `stasimo_footer_html` filters for classic themes.

= Why does the build need the base URL? =
JavaScript apps such as Docusaurus embed their base URL in the bundle. The plugin does not rewrite bundles.

= Is it safe? =
By default a mount is filtered: pages go through wp_kses() and their scripts are removed. A Trusted mount serves the build as it is, including its JavaScript, so it should only be used for sites you built yourself. Managing mounts, trusted or not, needs the manage_options and unfiltered_html capabilities (on multisite only super admins). Uploads are limited to allow-listed file types, unsafe paths are refused, and files are served only through WordPress. By default a build is written to the stasimo-static-site-mount folder in the uploads directory. Files there are public, like any other upload, and can be fetched directly, without the filtering. With the per-mount option Store in database, the code files of a build (HTML, JavaScript, CSS, JSON, SVG, WebAssembly) are stored in the database instead and never written to the filesystem; only media files (images, fonts, PDF, video) are written to that folder. The plugin writes no .htaccess, index.php or other helper files.

= Does the plugin contact external servers? =
No. It makes no external requests and collects no personal data.

= How do I deploy from GitHub Actions? =
Use the GitHub Action [wenisch-tech/stasimo-deploy-action](https://github.com/wenisch-tech/stasimo-deploy-action), or create an Application Password and POST the zipped build to `/wp-json/stasimo/v1/mounts/<name>/deploy`. An example workflow is in the plugin's `examples` folder.

== Screenshots ==

1. A documentation site mounted inside the theme's header and footer.
2. The Mounts list with status, page count and enable/disable.
3. Mount details: where it lives, look and feel, search engines, deploy commands and indexed pages.
4. The About page with a link to the documentation, an environment check and the REST and WP-CLI reference.

== Source code ==

The complete source, the logo and banner generators and the Docker test setup are on GitHub: https://github.com/wenisch-tech/wordpress-stasimo-static-site-mount

== Changelog ==

= 0.3.0 =
## [0.3.0](https://github.com/wenisch-tech/wordpress-stasimo-static-site-mount/compare/v0.2.0...v0.3.0) (2026-12-12)


### Features

* **release:** publish to WordPress.org SVN and expand the plugin description ([8e25212](https://github.com/wenisch-tech/wordpress-stasimo-static-site-mount/commit/8e25212ac1798d690c422b3ba0b62ab833512748))



= 0.2.0 =
## [0.2.0](https://github.com/wenisch-tech/wordpress-stasimo-static-site-mount/compare/v0.1.1...v0.2.0) (2026-12-12)


### Features

* **admin:** documentation link and support note on About page ([5769735](https://github.com/wenisch-tech/wordpress-stasimo-static-site-mount/commit/5769735ae3b4302e148fecb76cfc4ee974c1735c))



= 0.1.1 =
### [0.1.1](https://github.com/wenisch-tech/wordpress-stasimo-static-site-mount/compare/v0.1.0...v0.1.1) (2026-12-12)


### Documentation

* cleaner intro screenshot ([#5](https://github.com/wenisch-tech/wordpress-stasimo-static-site-mount/issues/5)) ([b2c365d](https://github.com/wenisch-tech/wordpress-stasimo-static-site-mount/commit/b2c365dd1287c0dcb44af7660ffd26b160aa53fa))
* Docusaurus documentation site, deployed by Stasimo itself [skip ci] ([885f9cf](https://github.com/wenisch-tech/wordpress-stasimo-static-site-mount/commit/885f9cfb8d986597ff511c53e12f48d79c54e268))



= 0.1.0 =
## 0.1.0 (2026-12-10)


### Features

* initial commit ([cbc2fb9](https://github.com/wenisch-tech/wordpress-static-site-mount/commit/cbc2fb943374f52aec417bf24a620a5bcf57c2c3))
* restructure ([201aba6](https://github.com/wenisch-tech/wordpress-static-site-mount/commit/201aba631d25947f285faa2e86b66a835ba1e324))
* security updates ([a74688a](https://github.com/wenisch-tech/wordpress-static-site-mount/commit/a74688a559de97b73fa1c14e10dcd7d68b3cb08d))
* updated / refactored naming ([3755a57](https://github.com/wenisch-tech/wordpress-static-site-mount/commit/3755a572a2d4c41b7a89785fc8275db832b76ce0))


### Bug Fixes

* added comments to function and removed native readFile() call ([86b3a18](https://github.com/wenisch-tech/wordpress-static-site-mount/commit/86b3a180af61f0ad3873006872b044a906f4153f))
* ensure proper paths ([d5683e2](https://github.com/wenisch-tech/wordpress-static-site-mount/commit/d5683e2e3d7c1874534b547254824db115fd0ee8))
* fixed several things relating to writing files in incorrect locations ([9ce8328](https://github.com/wenisch-tech/wordpress-static-site-mount/commit/9ce832843015d47e38ae83cceb3dfeab76b30cfe))
* fixed update folder ([6629e5c](https://github.com/wenisch-tech/wordpress-static-site-mount/commit/6629e5cedd781162cfe61e7fa8377ef4759c9875))
* introduced trusted mode ([3356837](https://github.com/wenisch-tech/wordpress-static-site-mount/commit/3356837e1bccb8c951233d39952ed07bf9ff5873))
* several minor graphic fixes ([3bf4522](https://github.com/wenisch-tech/wordpress-static-site-mount/commit/3bf4522e0d7935faebef9fb9434a76a179042651))
* switch to wp methods for file handling ([f4295c3](https://github.com/wenisch-tech/wordpress-static-site-mount/commit/f4295c360fe1ec4e4ac432a26b2b2ce07d7c3344))
* switched upload mechanism ([c915905](https://github.com/wenisch-tech/wordpress-static-site-mount/commit/c915905ff11849588ec83f14e472aeea0163c34a))
* update pipeline ([7f34683](https://github.com/wenisch-tech/wordpress-static-site-mount/commit/7f3468353b474424b7631702310cc8e4eb3fb9bc))



= 0.3.1 =
* Builds are stored in the stasimo-static-site-mount folder of the uploads directory (resolved with wp_upload_dir()). No .htaccess or index.php is written.
* New per-mount option Store in database: the code files of a build (HTML, JavaScript, CSS, JSON, SVG, WebAssembly) are stored in the database and only media files are written to the uploads folder.
* Removed the per-mount folder option and the stasimo_base_dir and stasimo_allow_external_dirs filters.
* Deleting the plugin removes its table, options and build folder.

