# Changelog

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and versions follow
[Semantic Versioning](https://semver.org/). See the git history for versions before 0.3.1.

## [Unreleased]

## [0.3.2] - 2026-12-11

### Fixed

- Convey works without a `mapper` module; its keys are then set with `vim.keymap.set`.

## [0.3.1] - 2026-12-11

### Fixed

- Moving the cursor no longer errors when the position popup was already closed by something else.
