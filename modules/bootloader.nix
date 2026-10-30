{
  flake.nixosModules.bootloader = {pkgs, ...}: {
    boot = {
      loader = {
        timeout = 3;
        efi.canTouchEfiVariables = true;
        grub = {
          efiSupport = true;
          device = "nodev";
        };
      };
      # plymouth = {
      #   enable = true;
      # };
      kernelPackages = pkgs.linuxPackages_latest;
    };
  };
}
