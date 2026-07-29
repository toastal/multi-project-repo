final: prev: {
  myapp-dev-shell = final.mkShell {
    inputsFrom = [
      final.libA
      final.libB
      final.libC
      final.libD
      final.myapp
    ];
    packages = [
      final.graphviz
      final.nixtamal
      (final.treefmt.withConfig {
        settings = {
          on-unmatched = "info";
          excludes = [ "nix/tamal/*" ];
          formatter = {
            nixfmt = {
              command = final.lib.getExe final.nixfmt;
              includes = [ "*.nix" ];
            };
            statix = {
              command = final.lib.getExe final.statix;
              options = "fix";
              no-positional-arg-support = true;
              includes = [ "*.nix" ];
            };
            deadnix = {
              command = final.lib.getExe final.deadnix;
              includes = [ "*.nix" ];
            };
            cmake-format = {
              command = final.lib.getExe final.cmake-format;
              options = "--in-place";
              includes = [
                "*.cmake"
                "CMakeLists.txt"
              ];
            };
          };
        };
      })
    ];
  };
}
