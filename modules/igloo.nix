{ self, ... }: {
  flake.nixosModules.igloo = _: {
    imports = with self.nixosModules; [
      system
      git
    ];
  };
}
