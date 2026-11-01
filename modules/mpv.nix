{ moduleWithSystem, ... }: {
  flake.nixosModules.mpv = moduleWithSystem (
    { self', ... }: {
      environment.systemPackages = [ self'.packages.mpv ];
    }
  );

  perSystem = { pkgs, ... }: {
    packages.mpv = pkgs.mpv;
    # packages.mpv = inputs.wrappers.wrappers.mpv.wrap {
    #   inherit pkgs;
    #   "mpv.conf".content = "";
    #   "mpv.inputs".content = "";
    # };
  };
}
