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
    #custom-close {
      border: 3px solid ${ink};
      border-radius: 1rem;
      padding: 4px 16px;
      margin: 6px 4px;
      color: ${ink};
      box-shadow: 0 4px 0 ${ink};
      font-family: "Symbols Nerd Font", sans-serif;
      font-size: 22px;
    }

    #custom-overview {
      background-color: ${f "view" 82};
    }

    #custom-drawer {
      background-color: ${f "edit" 82};
    }

    #custom-keyboard {
      background-color: ${f "tools" 82};
    }

    #custom-power {
      background-color: ${f "session" 82};
    }

    #custom-screenshot {
      background-color: ${f "tools" 82};
    }

    #custom-close {
      background-color: ${f "stop" 82};
    }

    #custom-overview:hover,
    #custom-drawer:hover,
    #custom-keyboard:hover,
    #custom-power:hover,
    #custom-screenshot:hover,
    #custom-close:hover {
      box-shadow: 0 6px 0 ${ink};
    }

    #custom-overview:active,
    #custom-drawer:active,
    #custom-keyboard:active,
    #custom-power:active,
    #custom-screenshot:active,
    #custom-close:active {
      box-shadow: 0 1px 0 ${ink};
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
      background-color: ${paper};
      background-image: none;
      color: ${ink};
      border: 3px solid ${ink};
      border-radius: 1.75rem;
      padding: 24px;
      margin: 0 0 8px 0;
      box-shadow: 0 8px 0 ${ink};
    }

    entry {
      background-color: ${raised};
      background-image: none;
      color: ${ink};
      border: 3px solid ${ink};
      border-radius: 1rem;
      padding: 8px 12px;
    }

    entry:focus {
      background-color: ${f "learn" 52};
      box-shadow: 0 4px 0 ${ink};
    }

    button {
      background-color: ${f "edit" 20};
      background-image: none;
      color: ${ink};
      border: 3px solid ${ink};
      border-radius: 1rem;
      padding: 8px;
      box-shadow: 0 4px 0 ${ink};
      font-family: "${font}", sans-serif;
      font-weight: 800;
    }

    button:hover {
      background-color: ${f "edit" 52};
      box-shadow: 0 6px 0 ${ink};
    }

    button:active {
      box-shadow: 0 1px 0 ${ink};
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
      background-color: ${f "session" 52};
      color: ${ink};
      border: 3px solid ${ink};
      border-radius: 1.5rem;
      box-shadow: 0 6px 0 ${ink};
      margin: 12px;
      font-family: "Symbols Nerd Font", sans-serif;
      font-weight: normal;
      font-size: 56px;
    }

    button:hover,
    button:focus {
      background-color: ${f "session" 74};
      box-shadow: 0 8px 0 ${ink};
    }

    #shutdown {
      background-color: ${f "stop" 74};
    }

    #shutdown:hover,
    #shutdown:focus {
      background-color: ${f "stop" 86};
    }
  '';

  lockCss = ''
    window {
      background-color: ${paper};
      color: ${ink};
      font-family: "${font}", sans-serif;
    }

    entry {
      background-color: ${raised};
      color: ${ink};
      border: 3px solid ${ink};
      border-radius: 1rem;
      padding: 10px 14px;
      box-shadow: 0 4px 0 ${ink};
    }

    entry:focus {
      background-color: ${f "edit" 20};
      border-color: ${a "edit"};
    }

    button {
      background-color: ${f "edit" 74};
      color: ${ink};
      border: 3px solid ${ink};
      border-radius: 1rem;
      padding: 10px 18px;
      box-shadow: 0 4px 0 ${ink};
      font-weight: 900;
    }

    button:hover,
    button:focus {
      background-color: ${f "edit" 86};
      box-shadow: 0 6px 0 ${ink};
    }

    #error-label,
    .error {
      color: ${a "stop"};
    }
  '';

  wofiCss = ''
    * {
      font-family: "${font}", sans-serif;
      font-size: 14px;
      font-weight: 700;
    }

    window {
      background-color: ${paper};
      color: ${ink};
      border: 3px solid ${ink};
      border-radius: 1.5rem;
      box-shadow: 0 8px 0 ${ink};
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
      background-color: ${f "tools" 52};
      border: 3px solid ${ink};
      box-shadow: 0 3px 0 ${ink};
    }
  '';
}
