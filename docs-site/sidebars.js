/** @type {import('@docusaurus/plugin-content-docs').SidebarsConfig} */
const sidebars = {
  docs: [
    'README',
    'Installation',
    'Quick-Start',
    {
      type: 'category', label: 'Guides', collapsed: true,
      items: ['Guides/Docusaurus', 'Guides/MkDocs-Material', 'Guides/Plain-HTML'],
    },
    {
      type: 'category', label: 'Deploying', collapsed: true,
      items: ['Deploying/Overview', 'Deploying/GitHub-Action', 'Deploying/REST-API', 'Deploying/WP-CLI'],
    },
    {
      type: 'category', label: 'Configuration', collapsed: true,
      items: [
        'Configuration/Mount-Settings',
        'Configuration/Page-Content',
        'Configuration/Theme-Integration',
        'Configuration/Storage',
        'Configuration/SEO-And-Sitemap',
      ],
    },
    'Hooks-And-Presets',
    'Security',
    'Troubleshooting',
    'Development',
  ],
};

export default sidebars;
