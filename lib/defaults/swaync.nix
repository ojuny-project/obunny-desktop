{ lib }:
{
  config = {
    positionX = "right";
    positionY = "top";
    layer = "overlay";
    control-center-layer = "top";
    "control-center-width" = 380;
    "control-center-height" = 640;
    "control-center-margin-top" = 12;
    "control-center-margin-bottom" = 12;
    "control-center-margin-right" = 12;
    "control-center-margin-left" = 12;
    "notification-window-width" = 380;
    "notification-icon-size" = 48;
    "notification-body-image-height" = 120;
    "notification-body-image-width" = 200;
    timeout = 6;
    "timeout-low" = 5;
    "timeout-critical" = 0;
    "fit-to-screen" = true;
    "hide-on-clear" = false;
    "hide-on-action" = true;
    "keyboard-shortcuts" = true;
    "image-visibility" = "when-available";
    "transition-time" = 200;
    "cssPriority" = "application";
    widgets = [
      "title"
      "dnd"
      "notifications"
    ];
    "widget-config" = {
      title = {
        text = "Notifications";
        "clear-all-button" = true;
        "button-text" = "Clear all";
      };
      dnd = {
        text = "Do not disturb";
      };
      notifications = {
        vexpand = true;
      };
    };
  };
}
