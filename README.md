<!-- template:start -->
<p align="center">
  <img src="assets/banner.png" width="720" alt="Zairakai npm-package template: start a new @zairakai package" />
</p>

# Zairakai npm-package Template

[![Main][tpl-pipeline-main-badge]][tpl-pipeline-main-link]
[![Develop][tpl-pipeline-develop-badge]][tpl-pipeline-develop-link]

Template of a new `@zairakai/*` npm package: TypeScript, ESM and CJS build, Vitest and the quality tooling of `@zairakai/js-dev-tools`.

It holds only what the package itself needs. The rest comes from dev-tools when you install, so a new package starts up to date.

<details>
<summary>Start a new package from this template</summary>

1. Copy this folder, then run `bash scripts/init.sh`. It asks for the slug, the description and the optional Service Desk address, replaces the placeholders, installs in Docker, publishes the files of dev-tools, formats them with `make quality-fix` and removes itself.
2. Reduce `.gitignore` to what the new repository really needs: it lists a lot on purpose, so delete the groups that do not apply. Keep the personal blocks of the [handbook standard][gitignore-standard].
3. Replace the banner and the icon in `assets/`, then fill in the Features and Usage sections of the README.

</details>

<details>
<summary>What dev-tools publishes and what stays in the template</summary>

| Published by `@zairakai/js-dev-tools` | Kept in the template |
| :--- | :--- |
| `LICENSE`, `.gitattributes`, `.npmrc`, `.editorconfig`, `Makefile` | `package.json`, `.gitignore`, `README.md` |
| The configs of `config/dev-tools/` and the editor bridges at the root | `src/index.ts`, `assets/` |
| `.gitlab-ci.yml` and the git hooks | `scripts/init.sh` and its tests, removed after the first run |
| `SECURITY.md`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md` | |

The versions in `package.json` are `latest`: after the install, `init.sh` writes the range of the version that was installed.

</details>

The README of the new package starts below the line: `init.sh` removes everything above it.

[tpl-pipeline-main-badge]: https://gitlab.com/zairakai/templates/npm-package/badges/main/pipeline.svg?ignore_skipped=true&key_text=Main
[tpl-pipeline-main-link]: https://gitlab.com/zairakai/templates/npm-package/-/commits/main
[tpl-pipeline-develop-badge]: https://gitlab.com/zairakai/templates/npm-package/badges/develop/pipeline.svg?ignore_skipped=true&key_text=Develop
[tpl-pipeline-develop-link]: https://gitlab.com/zairakai/templates/npm-package/-/commits/develop
[gitignore-standard]: https://gitlab.com/zairakai/handbook/-/blob/main/standards/gitignore.md

---
<!-- template:end -->

<p align="center">
  <img src="assets/banner.png" width="720" alt="@zairakai/{{PACKAGE_SLUG}}: {{PACKAGE_DESCRIPTION}}" />
</p>

# @zairakai/{{PACKAGE_SLUG}}

[![Main][pipeline-main-badge]][pipeline-main-link]
[![Develop][pipeline-develop-badge]][pipeline-develop-link]
[![Coverage][coverage-badge]][coverage-link]

[![License][license-badge]][license]
[![Security][security-badge]][security]
[![npm][npm-badge]][npm-link]
[![Release][gitlab-release-badge]][gitlab-release]

[![Node.js][node-badge]][node]
[![ESLint][eslint-badge]][eslint]
[![Prettier][prettier-badge]][prettier]
[![Vitest][vitest-badge]][vitest]
[![Knip][knip-badge]][knip]

{{PACKAGE_DESCRIPTION}}

---

## Features

- TODO

---

## Install

```bash
npm install @zairakai/{{PACKAGE_SLUG}}
```

---

## Usage

```typescript
import {} from '@zairakai/{{PACKAGE_SLUG}}'

// TODO
```

---

## Development

```bash
make quality       # eslint + prettier + knip + markdownlint
make quality-fix   # auto-fix all fixable issues
make test          # vitest
```

---

## Getting Help

[![License][license-badge]][license]
[![Security Policy][security-badge]][security]
[![Issues][issues-badge]][issues]

Made by [Zairakai][ecosystem]

## Statistics

![Statistics of {{PACKAGE_SLUG}}][stats-card]

<!-- Reference Links -->

[pipeline-main-badge]: https://gitlab.com/zairakai/npm-packages/{{PACKAGE_SLUG}}/badges/main/pipeline.svg?ignore_skipped=true&key_text=Main
[pipeline-main-link]: https://gitlab.com/zairakai/npm-packages/{{PACKAGE_SLUG}}/-/commits/main
[pipeline-develop-badge]: https://gitlab.com/zairakai/npm-packages/{{PACKAGE_SLUG}}/badges/develop/pipeline.svg?ignore_skipped=true&key_text=Develop
[pipeline-develop-link]: https://gitlab.com/zairakai/npm-packages/{{PACKAGE_SLUG}}/-/commits/develop
[coverage-badge]: https://gitlab.com/zairakai/npm-packages/{{PACKAGE_SLUG}}/badges/main/coverage.svg
[coverage-link]: https://gitlab.com/zairakai/npm-packages/{{PACKAGE_SLUG}}/-/pipelines?ref=main

[license-badge]: https://img.shields.io/badge/license-MIT-blue.svg
[license]: ./LICENSE
[security-badge]: https://img.shields.io/badge/security-scanned-green.svg
[security]: ./SECURITY.md
[npm-badge]: https://img.shields.io/npm/v/@zairakai/{{PACKAGE_SLUG}}
[npm-link]: https://www.npmjs.com/package/@zairakai/{{PACKAGE_SLUG}}
[gitlab-release-badge]: https://img.shields.io/gitlab/v/release/zairakai/npm-packages/{{PACKAGE_SLUG}}?logo=gitlab
[gitlab-release]: https://gitlab.com/zairakai/npm-packages/{{PACKAGE_SLUG}}/-/releases

[node-badge]: https://img.shields.io/badge/node.js-%3E%3D24-green.svg?logo=node.js
[node]: https://nodejs.org
[eslint-badge]: https://img.shields.io/badge/code%20style-eslint-4B32C3.svg?logo=eslint
[eslint]: https://eslint.org
[prettier-badge]: https://img.shields.io/badge/formatter-prettier-F7B93E.svg?logo=prettier
[prettier]: https://prettier.io
[vitest-badge]: https://img.shields.io/badge/test-vitest-6E9F18.svg?logo=vitest
[vitest]: https://vitest.dev
[knip-badge]: https://img.shields.io/badge/dead%20code-knip-EC4899.svg
[knip]: https://knip.dev

[issues-badge]: https://img.shields.io/gitlab/issues/open-raw/zairakai%2Fnpm-packages%2F{{PACKAGE_SLUG}}?logo=gitlab&label=Issues
[issues]: https://gitlab.com/zairakai/npm-packages/{{PACKAGE_SLUG}}/-/issues
[ecosystem]: https://gitlab.com/zairakai
[stats-card]: https://gitlab.com/zairakai/gitlab-profile/-/raw/main/assets/projects/{{PACKAGE_SLUG}}.svg
