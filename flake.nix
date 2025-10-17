{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    gleam2nix = {
      url = "git+https://git.isincredibly.gay/srxl/gleam2nix?ref=main";
      # inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-darwin"
        "x86_64-linux"
      ];
      perSystem =
        {
          inputs',
          self',
          pkgs,
          ...
        }:
        {
          packages = {
            default = self'.packages.gleam2nix-js-mwe;
            
            gleam2nix-js-mwe = inputs.gleam2nix.lib.${pkgs.system}.buildGleamApplication {
              pname = "gleam2nix_js_mwe";
              version = "0.0.0";
              src = pkgs.lib.sources.cleanSource ./.;
              gleamNix = import ./gleam.nix;
              target = "javascript";
            };
          };

          devShells.default = pkgs.mkShell {
            packages = [
              inputs'.gleam2nix.packages.gleam2nix
              pkgs.gleam
              pkgs.just
            ];
          };
        };
    };
}
