{ moduleWithSystem, ... }: {
  flake.nixosModules.cava = moduleWithSystem (
    { self', ... }: {
      environment.systemPackages = [ self'.packages.cava ];
    }
  );

  perSystem = { pkgs, ... }: {
    packages.cava = pkgs.cava;
    # packages.cava = inputs.wrappers.wrappers.cava.wrap {
    #   inherit pkgs;
    #   settings = {
    #     framerate = 60;
    #   };
    # };
  };
}
