{ ... }: {
  flake.nixosModules.ashomaly = { ... }: {
    users.users.ashomaly = {
      isNormalUser = true;
      initialPassword = "password";
      extraGroups = [
        "root"
        "wheel"
      ];
    };
  };
}
