{ lib, pkgs }:
let
  entry = package: desktop: icon: category: {
    inherit package desktop icon category;
  };
in
{
  gnome = [
    (entry pkgs.nautilus "org.gnome.Nautilus.desktop" "org.gnome.Nautilus" "tools")
    (entry pkgs.gnome-text-editor "org.gnome.TextEditor.desktop" "org.gnome.TextEditor" "edit")
    (entry pkgs.gnome-calculator "org.gnome.Calculator.desktop" "org.gnome.Calculator" "learn")
    (entry pkgs.evince "org.gnome.Evince.desktop" "org.gnome.Evince" "view")
    (entry pkgs.eog "org.gnome.eog.desktop" "org.gnome.eog" "view")
    (entry pkgs.totem "org.gnome.Totem.desktop" "org.gnome.Totem" "view")
    (entry pkgs.gnome-music "org.gnome.Music.desktop" "org.gnome.Music" "view")
  ];
  categoryNames = [
    "stop"
    "session"
    "learn"
    "view"
    "tools"
    "edit"
    "play"
    "other"
  ];
}
