{ inputs, ... }: {
  perSystem =
    {
      self',
      pkgs,
      lib,
      ...
    }:
    {
      packages.foot = inputs.wrappers.wrappers.foot.wrap {
        inherit pkgs;
        settings = {
          main = {
            shell = lib.getExe self'.packages.zsh;
          };
        };
      };
    };
}
