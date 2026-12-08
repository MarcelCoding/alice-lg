{
  inputs = {
    nixpkgs.url = "git+https://elbforge.org/m4rc3l/nuschtpkgs.git?ref=backports-26.11&shallow=1";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem
      (system:
        let
          pkgs = (import nixpkgs) {
            inherit system;
          };
        in
        {
          packages = rec {
            alice-lg = pkgs.callPackage ./package.nix { };
            default = alice-lg;
          };
        }
      ) // {
      overlays.default = _: prev: {
        inherit (self.packages."${prev.system}") alice-lg;
      };
    };
}
