# CLAUDE.md

Context for AI assistants working in this repository.

The Homebrew tap for the Model Delivery registry
(<https://github.com/model-delivery/registry>). One formula, `modelctl`,
which installs the released binary. Read `README.md` first.

- **`Formula/modelctl.rb` is written by `scripts/update.sh`.** Change the
  script, run it (`task update -- <version>`), commit both. `scripts/test.sh`
  fails when the committed formula differs from what the script writes.
- **The formula installs release archives only**, each checked against the
  SHA-256 in the release's own `checksums.txt`. No building from source, no
  download from anywhere but the registry's GitHub releases.
- **Nothing is committed by the schedule until it installs.** The
  `schedule.yaml` workflow writes the formula for the latest release, runs
  `quality.yaml` on it (install, `brew test`, `brew audit --strict`, macOS
  and Linux), and commits only if that passes. It uses the repository's own
  token; do not add a secret or a token from another repository.
- **What the formula says must be true of the registry**: the flags in the
  `service` block and the text of `caveats` are checked against the
  registry's README when either changes.
- `task check` must pass before a commit; it needs no network and no
  Homebrew. `task brew` is the real check and runs in CI.
- Workflows are named for their trigger (`pull-request.yaml`, `merge.yaml`,
  `schedule.yaml`); the checks live once, in `quality.yaml`. Actions are
  pinned by commit SHA.
- This repository is public. Nothing about private repositories, hosting
  or company setup goes into it.
