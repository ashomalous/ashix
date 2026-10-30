{ inputs, moduleWithSystem, ... }:
{
  flake.nixosModules.git = moduleWithSystem (
    { self', ... }: {
      programs.git.enable = true;
      programs.git.package = self'.packages.git;
    }
  );

  perSystem = { pkgs, ... }: {
    packages.git = inputs.wrappers.wrappers.git.wrap {
      inherit pkgs;
      settings = {
        user = {
          email = "ashomalous+github@gmail.com";
          user = "ashomaly";
        };
      };
    };
  };
}
