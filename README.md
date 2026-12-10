# Homebrew tap for Model Delivery

Installs [`modelctl`](https://github.com/model-delivery/registry), a
self-hosted registry and Hugging Face mirror for AI models and datasets,
on macOS and Linux.

```bash
brew install model-delivery/tap/modelctl
```

Then start the registry:

```bash
modelctl serve                  # in the foreground; prints an admin token on first start
brew services start modelctl    # or in the background
```

The [registry's README](https://github.com/model-delivery/registry#quick-start)
takes it from there. Problems with the registry itself belong in
[its issues](https://github.com/model-delivery/registry/issues); problems
with installing through Homebrew belong here.

## What the formula installs

The binary from the registry's
[release archives](https://github.com/model-delivery/registry/releases),
checked against the SHA-256 in that release's `checksums.txt`. Nothing is
built on your machine and nothing else is installed.

## How it stays current

A scheduled workflow asks GitHub for the registry's latest release. When
the formula is behind, it writes the formula for that version, installs and
tests it on macOS and Linux, and only then commits it. The formula is
written by `scripts/update.sh`; do not edit it by hand.

## Working here

```bash
task check             # the script's test; no network, no Homebrew
task update -- 0.5.0   # write the formula for a released version
task brew              # install, test and audit it with Homebrew
```

## Licence

Apache License 2.0. Copyright 2026 Spectrum Labs LLC.
