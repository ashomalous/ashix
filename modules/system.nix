{ self, ... }: {
  flake.nixosModules.system = _: {
    imports = with self.nixosModules; [
      bootloader
      networking
    ];
  };
}
