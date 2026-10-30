{...}: {
  flake.nixosModules.colemak = {...}: {
    services.xserver.xkb = {
      layout = "us";
      variant = "colemak";
    };

    console.useXkbConfig = true;
  };
}
