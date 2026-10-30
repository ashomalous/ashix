{ ... }: {
  flake.nixosModules.networking = { ... }: {
    networking = {
      networkmanager = {
        enable = true;
        dns = "none";
      };

      firewall.enable = true;
    };

    systemd.services.NetworkManager-wait-online.enable = false;
  };
}
