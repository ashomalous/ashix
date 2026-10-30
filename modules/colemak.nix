{
  flake.nixosModules.colemak = _: {
    services.xserver.xkb = {
      layout = "us";
      variant = "colemak";
    };

    console.useXkbConfig = true;
  };
}
