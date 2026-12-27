# Hobby Site

Hugo based website for Hobbies using github pages.

## Table of Contents

1. [Description](#description)
2. [Secrets](#secrets)
3. [Directory](#directory)
4. [Pre-commit](#pre-commit)
5. [Code Standards](#code-standards)
6. [Authors](#authors)
7. [Thank you](#thank-you)

## Description

A Hugo bases hobby site, that is hosted on GitHub pages on [hobby.tilelli.me](hobby.tilelli.me).
Site will explore various hobbies, such as as Skiing, improv, technology and camera/photo.
The site is designed as a process journal, not a portfolio and not a brand site.
Comment section is powered by Giscus.

_If there are any issue with site, please open an issue._

### Notes

Giscus is not active yet.

GitHub pages is not active yet.

### License Note

The code in this repository is licensed under the Apache License, Version 2.0 (see LICENSE).
All written content, photographs, and video on hobby.tilelli.me are copyrighted 2026 Anthony Tilelli,
are not covered by that license, and are all rights reserved.

I will attempt to make appropriate copyrights making in each document.

## Secrets

Store sensitive values/secrets in the `secrets` folder, a `.env` file, file
names that contain `*.no-git.*`, or end a file with `.passwd`.

__NOTE__: detect-secrets with pre-commit is used to reduce the risk of
committing sensitive values to git.

## Directory

- `.devcontainer` - config for the dev container.
- `.vscode` - config and hints for the vscode editor.
- `.github` - GitHub related files.
- `secrets` - holds most secrets for the project; most files in this directory
  will be ignored by git.
- `site` - location of the hugo based hobby site

## Pre-commit

Pre-commit hooks are used to enforce code quality and standards.
Pre-commit is active by default in the devcontainer.

### Init Secrets in Pre-Commit

Pre-commit expects a secrets.baseline to be generated.

1. Run `detect-secrets scan > .secrets.baseline` to init secrets.
2. Run `detect-secrets audit .secrets.baseline` to audit found secrets.
3. Run `git add .secrets.baseline`  to add the file to git.

## Code Standards

- LF line endings enforced via .gitattributes
- pre-commit hooks are used to enforce style and check for errors
  - Markdown linting with markdownlint-cli2
  - Secrets are detected with detect-secrets

## Authors

- Anthony Tilelli

## Thank you

- [Hugo Pre-commit](https://support.tools/hugo-blog-precommit-config/)
