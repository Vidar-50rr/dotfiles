// @ts-check

// This runs in Node.js - Don't use client-side code here (browser APIs, JSX...)

/**
 * Creating a sidebar enables you to:
 - create an ordered group of docs
 - render a sidebar for each doc of that group
 - provide next/previous navigation

 The sidebars can be generated from the filesystem, or explicitly defined here.

 Create as many sidebars as you want.

 @type {import('@docusaurus/plugin-content-docs').SidebarsConfig}
 */
const sidebars = {
  mainSidebar: [
    {
      type: 'category',
      label: 'Start here',
      collapsible: false,
      items: ['overview', 'setup', 'layout'],
    },
    {
      type: 'category',
      label: 'Configurations',
      items: ['shell', 'git', 'editor', 'terminal', 'assets-fonts'],
    },
    {
      type: 'category',
      label: 'Reference',
      items: ['linux-packages', 'node-ecosystem-commands'],
    },
    'maintenance',
  ],
};

export default sidebars;
