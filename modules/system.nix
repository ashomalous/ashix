{ self, ... }: {
  flake.nixosModules.system = _: {
    imports = with self.nixosModules; [
      ashomaly
      bootloader
      networking
    ];
  };
}
