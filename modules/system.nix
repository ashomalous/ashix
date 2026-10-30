{ ... }: {
  flake.nixosModules.system = { pkgs, lib, ... }: {
    environment.systemPackages = with pkgs; [ git ];

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  };
}
