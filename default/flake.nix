{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      lib = nixpkgs.lib;
      forAllSystems = fun: lib.genAttrs systems (system: fun nixpkgs.legacyPackages.${system});
    in
    {
      devShell = forAllSystems (
        pkgs:
        pkgs.mkShell {
          packages = with pkgs; [

          ];
        }
      );
    };
}
