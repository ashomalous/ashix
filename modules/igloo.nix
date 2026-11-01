{ self, ... }: {
  flake.nixosModules.igloo = _: {
    imports = with self.nixosModules; [
      ashomaly
      system
      git
      bluetooth
    ];
  };
}
