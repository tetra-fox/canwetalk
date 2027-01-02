{
  description = "canwetalk, a monophonic pitch and formant shifter plugin";

  inputs.devkit.url = "github:tetra-fox/devkit";

  outputs = {devkit, ...}: {
    devShells = devkit.lib.eachSystem devkit.lib.linux (
      pkgs: let
        mingw = devkit.lib.mingw pkgs;
      in {
        default = pkgs.mkShell {
          packages = [
            (devkit.lib.toolchain pkgs ./rust-toolchain.toml)
            pkgs.just
            # finds the audio libraries below for `just editor`
            pkgs.pkg-config
          ];

          # what the plugin as its own program plays through
          buildInputs = with pkgs; [
            alsa-lib
            libjack2
          ];

          # the mingw compiler builds the x86_64-pc-windows-gnu target
          env =
            mingw
            // {
              LD_LIBRARY_PATH = devkit.lib.windowLibs pkgs;
            };
        };
      }
    );

    formatter = devkit.formatter;
  };
}
