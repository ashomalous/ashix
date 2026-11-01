{ inputs, moduleWithSystem, ... }: {
  perSystem = moduleWithSystem (
    { self', pkgs, ... }: { lib, ... }: {
      packages.zsh = inputs.wrappers.wrappers.zsh.wrap {
        inherit pkgs;
        runtimePkgs = [
          pkgs.carapace
          pkgs.devenv
          pkgs.fzf
          pkgs.zoxide
        ];

        zshAliases = {
          ls = lib.getExe self'.packages.lsd;
          cat = lib.getExe self'.packages.bat;
          man = ''man -P "${lib.getExe self'.packages.bat} -p"'';
        };

        zshrc.content = # zshrc
          ''
            autoload -U compinit && compinit

            export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense'
            source <(${lib.getExe pkgs.carapace} _carapace)

            source <(${lib.getExe pkgs.fzf} --zsh)

            ${lib.getExe pkgs.any-nix-shell} zsh --info-right | source /dev/stdin

            export EDITOR=hx

            eval "$(${lib.getExe self'.packages.oh-my-posh} init zsh)" 

            eval "$(${lib.getExe pkgs.devenv} hook zsh)"

            eval "$(${lib.getExe pkgs.zoxide} init zsh --cmd cd)"
          '';
      };
    }
  );
}
