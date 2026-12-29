{ lib }:
{
  global = {
    tag_num = 1;
    monocle_tab_mode = 0;
    monocle_no_border = 1;
    monocle_no_gap = 1;
    monocle_no_radius = 1;
    border_px = 0;
    border_radius = 0;
    gap_inner_horizontal = 0;
    gap_inner_vertical = 0;
    gap_outer_horizontal = 0;
    gap_outer_vertical = 0;
    enable_hotarea = 0;
    hotarea_size = 0;
    xkb_rules_layout = "us";
    repeat_rate = 25;
    repeat_delay = 600;
    tap_to_click = 1;
    touch_enable = 1;
    touch_enable_mouse_emulation = 1;
    auto_reload_config = 1;
    animations = 1;
    animation_type_open = "zoom";
    animation_type_close = "zoom";
    layer_animations = 0;
    layer_animation_type_open = "zoom";
    layer_animation_type_close = "zoom";
  };

  env = {
    XDG_SESSION_DESKTOP = "obunny";
    XDG_CURRENT_DESKTOP = "obunny";
    QT_QPA_PLATFORM = "wayland;xcb";
    MOZ_ENABLE_WAYLAND = "1";
    OZONE_PLATFORM = "wayland";
    NIXOS_OZONE_WL = "1";
    WLR_RENDERER_ALLOW_SOFTWARE = "1";
  };

  var = { };

  execOnce = [
    "obunny-polkit-agent"
  ];

  exec = [ ];

  rules = {
    window_rule = [ ];
    tag_rule = [
      {
        id = 1;
        layout_name = "monocle";
      }
    ];
    layer_rule = [ ];
    monitor_rule = [ ];
    device_rule = [ ];
  };

  binds = {
    common = {
      "SUPER+Tab" = "toggleoverview";
      "SUPER+Q" = "killclient";
      "SUPER+V" = "spawn,obunny-clipboard";
      "SUPER+SHIFT+Escape" = "quit";
    };
  };

  mousebind = { };
  axisbind = { };
  gesturebind = { };
  switchbind = { };
}
