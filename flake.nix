{
  description = "Build cljfmt (weavejester/cljfmt) using clj-nix, with a runnable package and dev shell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    systems.url = "github:nix-systems/default";
    clj-nix = {
      url = "github:jlesquembre/clj-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      flake-parts,
      systems,
      clj-nix,
      ...
    }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = import systems;
      imports = [
        inputs.flake-parts.flakeModules.partitions
      ];

      partitionedAttrs = {
        checks = "dev";
        devShells = "dev";
        formatter = "dev";
      };

      partitions.dev = {
        extraInputsFlake = ./dev;
        module = {
          imports = [ ./dev/flake-module.nix ];
        };
      };

      perSystem =
        { pkgs, ... }:
        let
          # Build the Clojure app using clj-nix, sourcing deps from the local deps.edn.
          cljfmt-app = clj-nix.lib.mkCljApp {
            inherit pkgs;
            modules = [
              {
                # Use this repository (contains deps.edn with cljfmt dependency)
                projectSrc = ./.;
                name = "cljfmt";
                version = "0.15.2";
                # Use wrapper namespace with :gen-class that delegates to cljfmt.main
                # This is required because mkCljApp needs :gen-class for AOT compilation
                main-ns = "cljfmt.wrapper";
                # Use the locally generated deps-lock.json for reproducible builds
                lockfile = ./deps-lock.json;
              }
            ];
          };
        in
        {
          # Expose the cljfmt app as our default package
          packages.default = cljfmt-app;
          packages.cljfmt = cljfmt-app;

          # Expose a flake app for `nix run` convenience
          apps.default = {
            type = "app";
            program = "${cljfmt-app}/bin/cljfmt";
          };
        };
    };
}
