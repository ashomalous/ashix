{ self, ... }: {
  flake.nixosModules.igloo = _: {
    imports = with self.nixosModules; [
      ashomaly
      git
      bluetooth
      power
      intel
      system
    ];
  };
}
