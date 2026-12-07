{
  description = "canwetalk, a monophonic pitch and formant shifter plugin";

  inputs.ci.url = "github:tetra-fox/ci";

  outputs = {ci, ...}: {
    devShells = ci.lib.eachSystem ci.lib.linux (
      pkgs: let
        mingw = ci.lib.mingw pkgs;
      in {
        default = pkgs.mkShell {
          packages = [
            (ci.lib.toolchain pkgs ./rust-toolchain.toml)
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
              LD_LIBRARY_PATH = ci.lib.windowLibs pkgs;
            };
        };
      }
    );

    formatter = ci.formatter;
  };
}
