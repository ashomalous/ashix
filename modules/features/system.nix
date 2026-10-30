{ self, ... }: {
  flake.nixosModules.system = { pkgs, lib, ... }: {
    imports = with self.nixosModules; [ ashomaly ];

    environment.systemPackages = with pkgs; [ git ];

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  };
}
