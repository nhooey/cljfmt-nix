# cljfmt-nix

A Nix Flake package for [`weavejester/cljfmt`](https://github.com/weavejester/cljfmt).

## Version

This package builds [`weavejester/cljfmt 0.15.2`](https://github.com/weavejester/cljfmt/releases/tag/0.15.2).

## Building

1. Enter the Nix shell with `nix develop`. Run `menu` to list its commands.
2. Build with `nix build`, and check with `nix flake check`.

## Updating cljfmt

`cljfmt-nix bump VERSION` points `deps.edn`, `flake.nix` and this README at another upstream tag, then regenerates `deps-lock.json` with `cljfmt-nix lock`. `cljfmt-nix version --check` says whether they all agree. Run `cljfmt-nix --help` for the options.

The dev shell can't build while `deps.edn` and `deps-lock.json` disagree. When that happens, run the same tool from the checkout as `bin/cljfmt-nix lock`, with `python3`, `git` and `nix` on `PATH`.
