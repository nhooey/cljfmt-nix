# cljfmt-nix

> [!NOTE]
> **Retired:** Use [`pkgs.cljfmt`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/cl/cljfmt/package.nix) from `nixpkgs` directly instead of this flake.

## Why this repository is retired

When this repository was created in October 2025, [`pkgs.cljfmt`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/cl/cljfmt/package.nix) in `nixpkgs` (`pkgs/by-name/cl/cljfmt/package.nix`) lagged behind upstream `weavejester/cljfmt` at `0.13.4` while upstream was shipping `0.14.x`–`0.15.2`.
This flake built [`weavejester/cljfmt`](https://github.com/weavejester/cljfmt) hermetically with `clj-nix` so Clojure projects could pin newer `cljfmt` releases directly.

Since then, `nixpkgs` has actively maintained [`pkgs.cljfmt`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/cl/cljfmt/package.nix) (catching up to `0.15.3` on 2025-10-26 and tracking upstream releases through `0.16.6` in `nixpkgs-unstable`).
Because upstream `nixpkgs` now ships current [`weavejester/cljfmt`](https://github.com/weavejester/cljfmt) releases directly, this wrapper is no longer needed and is archived.

## Using `pkgs.cljfmt` from `nixpkgs`

Add `pkgs.cljfmt` directly to your dev shell, package `nativeBuildInputs`, or `treefmt-nix` configuration:

```nix
# In a devShell or derivation
{ pkgs, ... }:
{
  devShells.default = pkgs.mkShell {
    packages = [ pkgs.cljfmt ];
  };
}
```

```nix
# Or in treefmt-nix
{ pkgs, ... }:
{
  programs.cljfmt = {
    enable = true;
    package = pkgs.cljfmt;
  };
}
```

A Nix Flake package for [`weavejester/cljfmt`](https://github.com/weavejester/cljfmt).

## Version

This package builds [`weavejester/cljfmt 0.15.2`](https://github.com/weavejester/cljfmt/releases/tag/0.15.2).

## Building

1. Enter the Nix shell with `nix develop`. Run `menu` to list its commands.
2. Build with `nix build`, and check with `nix flake check`.

## Updating cljfmt

`cljfmt-nix bump VERSION` points `deps.edn`, `flake.nix` and this README at another upstream tag, then regenerates `deps-lock.json` with `cljfmt-nix lock`. `cljfmt-nix version --check` says whether they all agree. Run `cljfmt-nix --help` for the options.

The dev shell can't build while `deps.edn` and `deps-lock.json` disagree. When that happens, run the same tool from the checkout as `bin/cljfmt-nix lock`, with `python3`, `git` and `nix` on `PATH`.
