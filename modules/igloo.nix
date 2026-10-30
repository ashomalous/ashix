{ self, ... }: {
  flake.nixosModules.igloo = { ... }: {
    imports = with self.nixosModules; [ system ];
  };
}
