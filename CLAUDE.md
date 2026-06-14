# CLAUDE.md

## Purpose

This repo builds Docker **base images** for Kubevious and publishes them to
Docker Hub under the `kubevious/*` namespace.

## Images

### `node-builder` (`kubevious/node-builder`)

A Node.js build toolchain image used as a base for building Kubevious
Node.js/TypeScript projects.

- Base: `node:26.3.0-alpine3.24` (Node.js v26).
- Includes a C/C++ toolchain (`g++ gcc make linux-headers ...`), `bash`,
  `git`, `openssh`, and global npm tools: **pnpm**, `node-gyp`, `mocha`,
  `typescript`.
- Package manager: **pnpm** (this image intentionally does NOT ship `yarn`).

Files live in `node-builder/`:

- `Dockerfile` — image definition.
- `configuration.sh` — the single source of truth for the image name & tag.
- `build.sh` / `push.sh` / `build-and-push.sh` — local multi-arch
  (amd64 + arm64) build/publish helpers (require `setup.sh` to be run once to
  create the buildx builder).
- `run.sh` — start an interactive shell in the built image.
- `docker-entrypoint.sh` — prints versions of node / npm / pnpm.

## Image tagging & how to bump the tag

The tag is composed in `node-builder/configuration.sh` as
`${NODE_MAJOR_VERSION}-${IMAGE_REVISION}`, currently producing **`26-v1`**.
Every build also pushes `:latest`.

To **manually increment the image tag**, edit
`node-builder/configuration.sh`:

- Rebuilding the same Node major (base patch, new tool, dependency refresh):
  bump the revision — `IMAGE_REVISION=v1` → `v2` → `v3` ... (e.g. `26-v2`).
- Moving to a new Node.js major version: set `NODE_MAJOR_VERSION` (e.g. `28`)
  **and** update the pinned `FROM node:...` line in `node-builder/Dockerfile`,
  then reset `IMAGE_REVISION=v1`.

Commit the change; CI publishes the new tag (see below).

## CI / publishing

GitHub Actions workflow: `.github/workflows/node-builder.yml`.

- Triggers: push to `main` touching `node-builder/**` (or the workflow file),
  and manual `workflow_dispatch` from the Actions tab.
- Builds multi-arch (`linux/amd64`, `linux/arm64`) and pushes both the
  versioned tag (e.g. `26-v1`) and `:latest`, with the tags read directly from
  `configuration.sh`.

### Required repo secrets

- `DOCKERHUB_USERNAME` — Docker Hub user/org with push access to
  `kubevious/node-builder`.
- `DOCKERHUB_TOKEN` — Docker Hub access token (not the account password).
