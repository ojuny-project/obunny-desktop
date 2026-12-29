{ lib }:
{
  config = {
    layer = "top";
    position = "bottom";
    height = 56;
    spacing = 8;
    "modules-left" = [ ];
    "modules-center" = [
      "custom/overview"
      "custom/drawer"
      "custom/keyboard"
      "custom/power"
      "custom/screenshot"
      "custom/close"
    ];
    "modules-right" = [ ];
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
