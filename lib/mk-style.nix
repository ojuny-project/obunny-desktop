{ lib, palette }:
let
  font = palette.font;
  c = palette.color;
  f = palette.fill;
  a = palette.accent;
  ink = c "base07";
  paper = c "base00";
  raised = c "base01";
  surface = c "base02";
  muted = c "base03";
  secondary = c "base04";
  body = c "base05";
  strong = c "base06";

  hardShadow =
    offset:
    lib.concatStringsSep ", " (
      builtins.genList (_: "0 ${toString offset}px 0 ${ink}") 16
    );
in
{
  waybarCss = ''
    * {
      font-family: "${font}", sans-serif;
      font-size: 14px;
      font-weight: 800;
    }

    window#waybar {
      background-color: ${paper};
      color: ${ink};
      border-top: 3px solid ${ink};
    }

    #custom-overview,
    #custom-drawer,
    #custom-keyboard,
    #custom-power,
    #custom-screenshot,
    #custom-close,
    #custom-notification {
      border: 3px solid transparent;
      border-radius: 1rem;
      padding: 4px 16px;
      margin: 6px 4px;
      background-color: ${ink};
      background-image: linear-gradient(${f "view" 82}, ${f "view" 82}), none;
      background-clip: padding-box, border-box;
      color: ${ink};
      box-shadow: ${hardShadow 4};
      font-family: "Symbols Nerd Font", sans-serif;
      font-size: 22px;
    }

    #clock {
      border: 3px solid transparent;
      border-radius: 1rem;
      padding: 4px 16px;
      margin: 6px 4px;
      background-color: ${ink};
      background-image: linear-gradient(${f "learn" 52}, ${f "learn" 52}), none;
      background-clip: padding-box, border-box;
      color: ${ink};
      box-shadow: ${hardShadow 4};
      font-size: 16px;
    }

    #custom-overview {
      background-image: linear-gradient(${f "view" 82}, ${f "view" 82}), none;
    }

    #custom-drawer {
      background-image: linear-gradient(${f "edit" 82}, ${f "edit" 82}), none;
    }

    #custom-keyboard {
      background-image: linear-gradient(${f "tools" 82}, ${f "tools" 82}), none;
    }

    #custom-power {
      background-image: linear-gradient(${f "session" 82}, ${f "session" 82}), none;
    }

    #custom-screenshot {
      background-image: linear-gradient(${f "tools" 82}, ${f "tools" 82}), none;
    }

    #custom-close {
      background-image: linear-gradient(${f "stop" 82}, ${f "stop" 82}), none;
    }

    #custom-notification {
      background-image: linear-gradient(${f "other" 82}, ${f "other" 82}), none;
    }

    #custom-overview:hover,
    #custom-drawer:hover,
    #custom-keyboard:hover,
    #custom-power:hover,
    #custom-screenshot:hover,
    #custom-close:hover,
    #custom-notification:hover {
      box-shadow: ${hardShadow 6};
    }

    #custom-overview:active,
    #custom-drawer:active,
    #custom-keyboard:active,
    #custom-power:active,
    #custom-screenshot:active,
    #custom-close:active,
    #custom-notification:active {
      box-shadow: ${hardShadow 1};
    }
  '';

  drawerCss = ''
    window {
      background-color: transparent;
      background-image: none;
      color: ${ink};
      font-family: "${font}", sans-serif;
    }

    #drawer {
      background-color: ${ink};
      background-image: linear-gradient(${paper}, ${paper}), none;
      background-clip: padding-box, border-box;
      color: ${ink};
      border: 3px solid transparent;
      border-radius: 1.75rem;
      padding: 24px;
      margin: 0 0 8px 0;
      box-shadow: ${hardShadow 8};
    }

    entry {
      background-color: ${ink};
      background-image: linear-gradient(${raised}, ${raised}), none;
      background-clip: padding-box, border-box;
      color: ${ink};
      border: 3px solid transparent;
      border-radius: 1rem;
      padding: 8px 12px;
    }

    entry:focus {
      background-image: linear-gradient(${f "learn" 52}, ${f "learn" 52}), none;
      box-shadow: ${hardShadow 4};
    }

    button {
      background-color: ${ink};
      background-image: linear-gradient(${f "edit" 20}, ${f "edit" 20}), none;
      background-clip: padding-box, border-box;
      color: ${ink};
      border: 3px solid transparent;
      border-radius: 1rem;
      padding: 8px;
      box-shadow: ${hardShadow 4};
      font-family: "${font}", sans-serif;
      font-weight: 800;
    }

    button:hover {
      background-image: linear-gradient(${f "edit" 52}, ${f "edit" 52}), none;
      box-shadow: ${hardShadow 6};
    }

    button:active {
      box-shadow: ${hardShadow 1};
    }

    button label,
    entry label {
      color: ${ink};
    }

    image {
      background: none;
      background-image: none;
      border: none;
      box-shadow: none;
      -gtk-icon-shadow: none;
    }

    #category-button,
    #category-utility,
    #category-development,
    #category-game,
    #category-graphics,
    #category-internet-and-network,
    #category-office,
    #category-audio-video,
    #category-system-tools,
    #category-other {
      background-color: ${raised};
      background-image: none;
      background-clip: border-box;
      color: ${ink};
      border: 3px solid ${ink};
      border-bottom-width: 7px;
      border-radius: 0.95rem;
      padding: 6px 12px;
      margin: 0 4px 4px 4px;
      box-shadow: none;
      font-family: "${font}", sans-serif;
      font-weight: 800;
    }

    #category-utility {
      background-color: ${f "tools" 52};
    }

    #category-development {
      background-color: ${f "edit" 52};
    }

    #category-game {
      background-color: ${f "play" 52};
    }

    #category-graphics {
      background-color: ${f "stop" 52};
    }

    #category-internet-and-network {
      background-color: ${f "other" 52};
    }

    #category-office {
      background-color: ${f "learn" 52};
    }

    #category-audio-video {
      background-color: ${f "view" 52};
    }

    #category-system-tools {
      background-color: ${f "session" 52};
    }

    #category-other {
      background-color: ${f "other" 52};
    }

    #categories {
      background-color: transparent;
      padding-bottom: 8px;
    }

    #pinned-box {
      padding-bottom: 8px;
      border-bottom: 3px solid ${ink};
    }

    #files-box {
      padding: 8px;
      border: 3px solid ${ink};
      border-radius: 1rem;
      background-color: ${raised};
    }

    #math-label {
      font-weight: 900;
      font-size: 16px;
    }
  '';

  wlogoutCss = ''
    * {
      background-image: none;
      box-shadow: none;
    }

    window {
      background-color: ${paper};
      color: ${ink};
      font-family: "${font}", sans-serif;
    }

    button {
      background-color: ${ink};
      background-image: linear-gradient(${f "session" 52}, ${f "session" 52}), none;
      background-clip: padding-box, border-box;
      color: ${ink};
      border: 3px solid transparent;
      border-radius: 1.5rem;
      box-shadow: ${hardShadow 6};
      margin: 12px;
      font-family: "Symbols Nerd Font", sans-serif;
      font-weight: normal;
      font-size: 56px;
    }

    button:hover,
    button:focus {
      background-image: linear-gradient(${f "session" 74}, ${f "session" 74}), none;
      box-shadow: ${hardShadow 8};
    }

    #shutdown {
      background-image: linear-gradient(${f "stop" 74}, ${f "stop" 74}), none;
    }

    #shutdown:hover,
    #shutdown:focus {
      background-image: linear-gradient(${f "stop" 86}, ${f "stop" 86}), none;
    }
  '';

  lockCss = ''
    window {
      background-color: ${paper};
      background-size: cover;
      background-position: center;
      background-repeat: no-repeat;
      color: ${ink};
      font-family: "${font}", sans-serif;
    }

    #window-box {
      background-color: ${raised};
      border: 3px solid ${ink};
      border-radius: 1.6rem;
      padding: 28px 32px;
      box-shadow: ${hardShadow 8};
    }

    #clock-label {
      color: ${ink};
      font-size: 64px;
      font-weight: 900;
    }

    #date-label {
      color: ${strong};
      font-size: 18px;
      font-weight: 800;
    }

    #input-label {
      color: ${ink};
      font-weight: 800;
    }

    entry,
    #input-field {
      background-color: ${ink};
      background-image: linear-gradient(${raised}, ${raised}), none;
      background-clip: padding-box, border-box;
      color: ${ink};
      border: 3px solid transparent;
      border-radius: 1rem;
      padding: 10px 14px;
      box-shadow: ${hardShadow 4};
    }

    entry:focus,
    #input-field:focus {
      background-color: ${a "edit"};
      background-image: linear-gradient(${f "edit" 20}, ${f "edit" 20}), none;
    }

    button,
    #unlock-button {
      background-color: ${ink};
      background-image: linear-gradient(${f "edit" 74}, ${f "edit" 74}), none;
      background-clip: padding-box, border-box;
      color: ${ink};
      border: 3px solid transparent;
      border-radius: 1rem;
      padding: 10px 18px;
      margin-bottom: 8px;
      box-shadow: ${hardShadow 4};
      font-weight: 900;
    }

    button:hover,
    button:focus,
    #unlock-button:hover,
    #unlock-button:focus {
      background-image: linear-gradient(${f "edit" 86}, ${f "edit" 86}), none;
      box-shadow: ${hardShadow 6};
    }

    #warning-label {
      color: ${a "learn"};
      font-weight: 800;
    }

    #error-label,
    .error {
      color: ${a "stop"};
      font-weight: 800;
    }
  '';

  wofiCss = ''
    * {
      font-family: "${font}", sans-serif;
      font-size: 14px;
      font-weight: 700;
    }

    window {
      background-color: ${ink};
      background-image: linear-gradient(${paper}, ${paper}), none;
      background-clip: padding-box, border-box;
      color: ${ink};
      border: 3px solid transparent;
      border-radius: 1.5rem;
      box-shadow: ${hardShadow 8};
    }

    #input {
      background-color: ${raised};
      color: ${ink};
      border: 3px solid ${ink};
      border-radius: 1rem;
      padding: 6px 12px;
    }

    #entry {
      padding: 8px 12px;
      border-radius: 1rem;
      border: 2px solid transparent;
    }

    #entry:selected {
      background-color: ${ink};
      background-image: linear-gradient(${f "tools" 52}, ${f "tools" 52}), none;
      background-clip: padding-box, border-box;
      border: 3px solid transparent;
      box-shadow: ${hardShadow 3};
    }
  '';

  swayncCss = ''
    * {
      font-family: "${font}", sans-serif;
      font-size: 14px;
      font-weight: 700;
      color: ${ink};
    }

    .blank-window,
    .floating-notifications {
      background-color: transparent;
    }

    .notification-row {
      outline: none;
    }

    .notification {
      background-color: ${ink};
      background-image: linear-gradient(${raised}, ${raised}), none;
      background-clip: padding-box, border-box;
      color: ${ink};
      border: 3px solid transparent;
      border-radius: 1.5rem;
      margin: 8px 12px;
      box-shadow: ${hardShadow 6};
    }

    .notification.low {
      background-color: ${a "learn"};
      background-image: linear-gradient(${f "learn" 20}, ${f "learn" 20}), none;
    }

    .notification.critical {
      background-color: ${a "stop"};
      background-image: linear-gradient(${f "stop" 20}, ${f "stop" 20}), none;
    }

    .notification-content {
      background-color: transparent;
      color: ${ink};
      padding: 8px 10px;
    }

    .notification-default-action,
    .notification-action {
      background-color: transparent;
      color: ${ink};
      border: none;
      padding: 4px;
    }

    .notification-default-action:hover,
    .notification-action:hover {
      background-color: ${f "edit" 20};
      border-radius: 1rem;
    }

    .notification label,
    .floating-notifications label {
      color: ${ink};
    }

    .summary {
      color: ${ink};
      font-weight: 900;
    }

    .body {
      color: ${ink};
    }

    .notification .time,
    .time {
      color: ${secondary};
      font-size: 12px;
    }

    .body-image {
      background-color: transparent;
      border-radius: 1rem;
    }

    .close-button {
      background-color: ${ink};
      background-image: linear-gradient(${paper}, ${paper}), none;
      background-clip: padding-box, border-box;
      color: ${ink};
      border: 2px solid transparent;
      border-radius: 999px;
      margin: 2px;
      padding: 2px;
    }

    .close-button:hover {
      background-image: linear-gradient(${f "stop" 52}, ${f "stop" 52}), none;
      box-shadow: ${hardShadow 3};
    }

    .control-center {
      background-color: ${ink};
      background-image: linear-gradient(${paper}, ${paper}), none;
      background-clip: padding-box, border-box;
      color: ${ink};
      border: 3px solid transparent;
      border-radius: 1.75rem;
      padding: 12px;
      margin: 12px;
      box-shadow: ${hardShadow 8};
    }

    .control-center-list {
      background-color: transparent;
    }

    .control-center label {
      color: ${ink};
    }

    .control-center .control-center-list-placeholder {
      color: ${secondary};
      opacity: 1;
    }

    .widget-title {
      margin: 4px 4px 10px 4px;
    }

    .widget-title > label,
    .widget-title label {
      color: ${ink};
      font-size: 18px;
      font-weight: 900;
    }

    .widget-title > button,
    .widget-buttons > button {
      background-color: ${ink};
      background-image: linear-gradient(${f "edit" 52}, ${f "edit" 52}), none;
      background-clip: padding-box, border-box;
      color: ${ink};
      border: 3px solid transparent;
      border-radius: 1rem;
      padding: 6px 12px;
      box-shadow: ${hardShadow 4};
      font-weight: 800;
    }

    .widget-title > button:hover,
    .widget-buttons > button:hover {
      background-image: linear-gradient(${f "edit" 74}, ${f "edit" 74}), none;
      box-shadow: ${hardShadow 6};
    }

    .widget-title > button:active,
    .widget-buttons > button:active {
      box-shadow: ${hardShadow 1};
    }

    .widget-dnd {
      background-color: ${ink};
      background-image: linear-gradient(${raised}, ${raised}), none;
      background-clip: padding-box, border-box;
      color: ${ink};
      border: 3px solid transparent;
      border-radius: 1rem;
      padding: 8px 12px;
      margin: 4px 4px 10px 4px;
      box-shadow: ${hardShadow 4};
    }

    .widget-dnd label,
    .widget-dnd > label {
      color: ${ink};
      font-weight: 800;
    }

    .widget-dnd > switch {
      background-color: ${ink};
      background-image: linear-gradient(${paper}, ${paper}), none;
      background-clip: padding-box, border-box;
      color: ${ink};
      border: 3px solid transparent;
      border-radius: 999px;
      box-shadow: ${hardShadow 3};
    }

    .widget-dnd > switch:checked {
      background-image: linear-gradient(${f "edit" 74}, ${f "edit" 74}), none;
    }

    .widget-dnd > switch slider {
      background-color: ${ink};
      border: 2px solid ${ink};
      border-radius: 999px;
    }

    .widget-label,
    .widget-label label,
    .widget-label > label {
      color: ${ink};
      font-size: 16px;
      font-weight: 800;
    }

    .widget-mpris {
      background-color: ${ink};
      background-image: linear-gradient(${raised}, ${raised}), none;
      background-clip: padding-box, border-box;
      color: ${ink};
      border: 3px solid transparent;
      border-radius: 1rem;
      padding: 8px 12px;
      margin: 4px;
      box-shadow: ${hardShadow 4};
    }

    .widget-mpris label,
    .widget-mpris button {
      color: ${ink};
    }
  '';
}
