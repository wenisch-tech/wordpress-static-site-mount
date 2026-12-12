// @ts-check
import { themes as prismThemes } from 'prism-react-renderer';

/** @type {import('@docusaurus/types').Config} */
const config = {
  title: 'Stasimo',
  tagline: 'Mount a static site inside your WordPress theme',
  favicon: 'img/favicon.png',
  // Override through the environment for the sub-path the docs are mounted at.
  url: process.env.DOCS_URL || 'https://wenisch-tech.github.io',
  baseUrl: process.env.DOCS_BASE_URL || '/wordpress-stasimo-static-site-mount/',
  organizationName: 'wenisch-tech',
  projectName: 'wordpress-stasimo-static-site-mount',
  onBrokenLinks: 'throw',
  onBrokenAnchors: 'warn',
  trailingSlash: true,

  // The pages are plain CommonMark; only files that opt in via .mdx are parsed as MDX.
  markdown: {
    format: 'detect',
    mermaid: true,
    hooks: { onBrokenMarkdownLinks: 'throw' },
  },
  plugins: ['docusaurus-plugin-image-zoom'],
  themes: [
    '@docusaurus/theme-mermaid',
    [
      '@easyops-cn/docusaurus-search-local',
      { hashed: true, docsDir: '../docs', indexBlog: false, docsRouteBasePath: '/', highlightSearchTermsOnTargetPage: true },
    ],
  ],

  presets: [
    [
      'classic',
      /** @type {import('@docusaurus/preset-classic').Options} */
      ({
        docs: {
          path: '../docs',
          routeBasePath: '/',
          sidebarPath: './sidebars.js',
          editUrl: 'https://github.com/wenisch-tech/wordpress-stasimo-static-site-mount/edit/main/docs/',
        },
        blog: false,
        theme: { customCss: './src/css/custom.css' },
      }),
    ],
  ],

  themeConfig: /** @type {import('@docusaurus/preset-classic').ThemeConfig} */ ({
    image: 'img/social-card.png',
    colorMode: { defaultMode: 'light', respectPrefersColorScheme: false },
    navbar: {
      title: 'Stasimo',
      logo: { alt: 'Stasimo', src: 'img/logo.png' },
      items: [
        { type: 'docSidebar', sidebarId: 'docs', position: 'left', label: 'Documentation' },
        {
          href: 'https://github.com/wenisch-tech/wordpress-stasimo-static-site-mount', position: 'right',
          className: 'navbar-icon navbar-icon--github', 'aria-label': 'GitHub repository', title: 'GitHub repository',
        },
      ],
    },
    footer: {
      style: 'dark',
      copyright:
        'Stasimo - Static Site Mount is open-source software made in Germany, licensed under GPL-2.0-or-later.<br/>' +
        '<a href="https://github.com/wenisch-tech/wordpress-stasimo-static-site-mount">GitHub</a> · ' +
        '<a href="https://github.com/wenisch-tech/wordpress-stasimo-static-site-mount/issues/new">Report a bug</a>',
    },
    // Click an image to enlarge it.
    zoom: {
      selector: '.markdown img:not(.no-zoom)',
      background: { light: 'rgba(11, 18, 48, 0.82)', dark: 'rgba(11, 18, 48, 0.9)' },
      config: { margin: 24 },
    },
    docs: { sidebar: { hideable: true, autoCollapseCategories: true } },
    tableOfContents: { minHeadingLevel: 2, maxHeadingLevel: 3 },
    prism: {
      theme: prismThemes.github,
      darkTheme: prismThemes.dracula,
      additionalLanguages: ['bash', 'yaml', 'php', 'json', 'nginx', 'apacheconf'],
    },
    mermaid: { theme: { light: 'neutral', dark: 'dark' } },
  }),
};

export default config;
