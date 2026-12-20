# Website

This website is built using [Docusaurus](https://docusaurus.io/), a modern static website generator.

## Installation

```bash
pnpm install
```

## Local Development

```bash
pnpm start
```

This command starts a local development server and opens up a browser window. Most changes are reflected live without having to restart the server.

## Build

```bash
pnpm build
```

This command generates static content into the `build` directory and can be served using any static contents hosting service.

## Deployment

The documentation source is on `master`; generated site files are published to
`gh-pages`, configured in `docusaurus.config.js`. Deploy from this directory
after pushing the source changes.

For a local production build:

```bash
pnpm build
```

Deploy (this command builds again and force-pushes to `gh-pages`):

```bash
USE_SSH=true pnpm deploy
```

`pnpm deploy` builds the site and force-pushes generated files to `gh-pages`.
Do not edit that branch or merge `master` into it. If SSH authentication is
unavailable, use HTTPS authentication:

```bash
GIT_USER=<Your GitHub username> pnpm deploy
```
