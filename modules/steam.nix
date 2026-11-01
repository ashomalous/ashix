{ modulesWithSystem, ... }: {
  flake.nixosModules.steam = modulesWithSystem (
    {
      inputs',
      self',
      pkgs,
      ...
    }:
    {
      environment.systemPackages = [
        inputs'.sls-steam.packages.default
      ];

      programs.steam = {
        enable = true;
        protontricks = true;
        extraCompatPackages = with pkgs; [
          proton-ge-bin
        ];

        package = self'.packages.steam;
      };
    }
  );

  perSystem = { inputs', pkgs, ... }: {
    packages.steam = pkgs.steam.override {
      extraEnv.LD_AUDIT = "${inputs'.sls-steam.packages.sls-steam}/library-inject.so:${inputs'.sls-steam.packages.sls-steam}/SLSsteam.so";
    };
  };
}
