{ self, ... }: {
  flake.nixosModules.ashomaly = { ... }: {
    imports = with self.nixosModules; [ colemak locale ];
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
