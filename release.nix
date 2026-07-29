let
  sources = import ./nix/tamal { };
  pkgs = import sources.nixpkgs {
    overlays = [
      (import ./overlay.nix)
      (import ./overlay-dev.nix)
    ];
  };
in
{
  inherit (pkgs)
    libA
    libB
    libC
    libD
    myapp
    ;

  myapp-static = pkgs.pkgsStatic.myapp;
  myapp-win64 = pkgs.pkgsCross.mingwW64.myapp;
  myapp-aarch64 = pkgs.pkgsCross.aarch64-multiplatform.myapp;

  default = pkgs.myapp;
  devShell = pkgs.myapp-dev-shell;
}
