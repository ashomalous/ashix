{ self, ... }: {
  flake.nixosModules.system = { pkgs, ... }: {
    imports = with self.nixosModules; [
      ashomaly
      bootloader
      networking
    ];

    environment.systemPackages = with pkgs; [ git ];
  };
}
