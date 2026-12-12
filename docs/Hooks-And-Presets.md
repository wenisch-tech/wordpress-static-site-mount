---
title: Hooks and presets
description: Filters and actions to change titles, header and footer, allowed file types and the available generator presets.
---

# Hooks and presets

## Filters

| Filter | Arguments | Use it to |
|---|---|---|
| `stasimo_presets` | `array $presets` | add or change a [generator type](#add-a-preset) |
| `stasimo_title` | `string $title, array $mount, string $rel_url` | change a page's title |
| `stasimo_description` | `string $description, array $mount, string $rel_url` | change a page's meta description |
| `stasimo_header_html` | `string $html` | supply the header (for classic themes) or change the block theme's header |
| `stasimo_footer_html` | `string $html` | supply or change the footer |
| `stasimo_host_css` | `string $css` | change the baseline CSS of `.stasimo-host` (default: font size 16px, line height 1.5, weight 400, left-aligned) |
| `stasimo_mime_types` | `array $types` | change the allowed file extensions and their MIME types |
| `stasimo_filtered_html` | `array $allowed` | change the tags and attributes a *Filtered* mount may keep (the list given to `wp_kses()`) |

## Action

| Action | Arguments | Fires |
|---|---|---|
| `stasimo_deployed` | `array $mount, array $index` | after a deploy has switched the mount to the new build and indexed it |

```php
// Purge a page cache after every deploy.
add_action( 'stasimo_deployed', function ( $mount, $index ) {
    if ( function_exists( 'my_cache_purge_all' ) ) {
        my_cache_purge_all();
    }
}, 10, 2 );
```

## Classic themes

With a classic theme there are no template parts to print. Give the plugin the markup instead:

```php
add_filter( 'stasimo_header_html', function ( $html ) {
    return $html ?: '<header class="site-header">My site</header>';
} );
add_filter( 'stasimo_footer_html', function ( $html ) {
    return $html ?: '<footer class="site-footer">© My site</footer>';
} );
```

## Add a preset

A *type* is a preset for a known generator. Add your own when several mounts need the same settings:

```php
add_filter( 'stasimo_presets', function ( $presets ) {
    $presets['hugo-book'] = array(
        'label'     => 'Hugo Book',
        'hide'      => '.book-header, .book-footer',
        'remove'    => '',
        'theme_key' => '',
        'css'       => '',
    );
    return $presets;
} );
```

| Key | Meaning |
|---|---|
| `label` | name shown in the *Type* dropdown |
| `hide` | CSS selectors hidden on every page of the mount |
| `remove` | simple selectors removed on the server |
| `theme_key` | the generator's own `localStorage` key for its colour mode (used with the mount's *Light/dark key*) |
| `css` | extra CSS; `{offset}` is replaced by the mount's header offset in pixels |
| `body_attr` | optional: `name`, `dark` and `light` values of a body attribute that carries the colour scheme (MkDocs Material uses `data-md-color-scheme` with `slate` and `default`) |

The built-in presets are `docusaurus`, `mkdocs-material` and `generic`.

## Allowed file types

Change the whitelist with `stasimo_mime_types`. Remember that adding a type means a deploy may now contain it; do not add executable types. See [Security](./Security.md#allowed-file-types).
