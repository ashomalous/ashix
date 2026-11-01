{ inputs, moduleWithSystem, ... }: {
  flake.nixosModules.mangowc = moduleWithSystem (
    { self', pkgs, ... }: {
      programs.mangowc.enable = true;
      programs.mangowc.package = self'.packages.mangowc;

      xdg.portal = {
        enable = true;
        extraPortals = with pkgs; [
          xdg-desktop-portal-gtk
          xdg-desktop-portal-wlr
        ];
      };
    }
  );

  perSystem =
    {
      self',
      pkgs,
      lib,
      ...
    }:
    {
      packages.mangowc = inputs.wrappers.wrappers.mangowc.wrap {
        inherit pkgs;
        autostart_sh = # sh
          ''
            ${lib.getExe pkgs.wl-clip-persist} --clipboard regular --reconnect-tries 0 &
            ${lib.getExe' pkgs.wl-clipboard "wl-paste"} --type text --watch ${lib.getExe pkgs.cliphist} store &
          '';

        settings =
          let
            mainMod = "SUPER";
          in
          {
            cursor_size = 24;
            cursor_theme = "Bibata-Modern-Ice";

            repeat_rate = 25;
            repeat_delay = 250;
            xkb_rules_layout = "us";
            xkb_rules_variant = "colemak";

            tap_to_click = 1;
            tap_and_drag = 1;

            bind = [
              "${mainMod},r,reload_config"

              ''${mainMod},p,spawn,${lib.getExe pkgs.grim} -g "$(${lib.getExe pkgs.slurp})"''
              ''${mainMod},p,spawn_shell,f=$(${lib.getExe pkgs.mktemp} -t screenshot-XXXXXX.png) && ${lib.getExe pkgs.grim} -g "$(${lib.getExe pkgs.slurp})" "$f" && wl-copy < "$f" && rm -f "$f"''

              "${mainMod},Return,spawn,${lib.getExe self'.packages.foot}"
              "${mainMod},space,spawn,${lib.getExe' pkgs.wmenu "wmenu-run"} -i -l 10"
            ]
            ++ (lib.flatten (
              map
                (
                  index:
                  let
                    i = toString index;
                  in
                  [
                    "${mainMod},${i},comboview,${i}"
                    "${mainMod}+SHIFT,${i},tag,${i}"
                  ]
                )
                [
                  1
                  2
                  3
                  4
                  5
                  6
                  7
                  8
                  9
                ]
            ))
            ++ [
              "${mainMod},z,zoom"
              "${mainMod},q,killclient"
              "${mainMod}+SHIFT,q,quit"

              "NONE,XF86AudioRaiseVolume,spawn,wpctl set-volume @DEFAULT_SINK@ 5%+"
              "NONE,XF86AudioLowerVolume,spawn,wpctl set-volume @DEFAULT_SINK@ 5%-"
              "NONE,XF86AudioMute,spawn,wpctl set-mute @DEFAULT_SINK@ toggle"
              "SHIFT,XF86AudioMute,spawn,wpctl set-mute @DEFAULT_SOURCE@ toggle"
            ];

            animations = 0;
            gappih = 0;
            gappiv = 0;
            gappoh = 0;
            gappov = 0;
            borderpx = 2;
            no_border_when_single = 1;

            mousebind = [
              "${mainMod},btn_left,moveresize,curmove"
              "${mainMod},btn_right,moveresize,curresize"
            ];

            new_is_master = 0;
            enable_hotarea = 0;
            warpcursor = 1;
            sloppyfocus = 1;
            axis_bind_apply_timeout = 100;
            drag_tile_to_tile = 1;
            enable_floating_snap = 0;
            snap_distance = 30;
          };
      };
    };
}
