{ inputs, self, ... }:
let
  hosts = {
    x86_64-linux = [ "igloo" ];
  };

  lib = inputs.nixpkgs.lib;
in
{
  flake.nixosConfigurations = lib.concatMapAttrs (
    architecture: hostnames:
    builtins.listToAttrs (
      map (hostname: {
        name = hostname;
        value = lib.nixosSystem {
          system = architecture;
          modules = [
            self.nixosModules.${hostname}
            {
              networking.hostName = hostname;
            }
          ];
        };
      }) hostnames
    )
  ) hosts;
}
