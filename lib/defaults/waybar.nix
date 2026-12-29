{ lib }:
{
  config = {
    layer = "top";
    position = "bottom";
    height = 56;
    spacing = 8;
    "modules-left" = [ "clock" ];
    "modules-center" = [
      "custom/overview"
      "custom/drawer"
      "custom/keyboard"
      "custom/power"
      "custom/screenshot"
      "custom/close"
    ];
    "modules-right" = [ "custom/notification" ];
    clock = {
      format = "{:%H:%M  %a %d %b}";
      tooltip-format = "{:%A %d %B %Y}";
      interval = 1;
    };
    "custom/notification" = {
      tooltip = false;
      format = "{icon}";
      "format-icons" = {
        notification = "󰂚";
        none = "󰂜";
        "dnd-notification" = "󰂛";
        "dnd-none" = "󰂛";
      };
      "return-type" = "json";
      exec = "swaync-client -swb";
      "on-click" = "swaync-client -t -sw";
      "on-click-right" = "swaync-client -d -sw";
      escape = true;
    };
    "custom/overview" = {
      format = "󰕰";
      tooltip = false;
      "on-click" = "mmsg dispatch toggleoverview";
    };
    "custom/drawer" = {
      format = "󰀻";
      tooltip = false;
      "on-click" = "obunny-drawer";
    };
    "custom/keyboard" = {
      format = "󰌌";
      tooltip = false;
      "on-click" = "obunny-osk-toggle";
    };
    "custom/power" = {
      format = "󰐥";
      tooltip = false;
      "on-click" = "obunny-power-menu";
    };
    "custom/screenshot" = {
      format = "󰄀";
      tooltip = false;
      "on-click" = "obunny-screenshot";
    };
    "custom/close" = {
      format = "󰅖";
      tooltip = false;
      "on-click" = "obunny-close";
    };
  };
}
