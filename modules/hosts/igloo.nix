{ inputs, self, ... }: {
  flake.nixosConfigurations.igloo = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [ system ];
  };
}
