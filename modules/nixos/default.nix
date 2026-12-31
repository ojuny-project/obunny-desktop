{ self, inputs, ... }:
{
  flake.modules.nixos.obunny-desktop = {
    imports = [
      self.modules.nixos.obunny-desktop-base
      inputs.stylix.nixosModules.stylix
    ];
  };

  flake.modules.nixos.obunny-desktop-base =
    { config, lib, pkgs, ... }:
    let
      cfg = config.desktop.obunny;
      theme = import ../../lib/theme.nix { inherit lib; };
      font = config.stylix.fonts.sansSerif.name;
      appsLib = import ../../lib/apps.nix { inherit lib pkgs; };
      effectiveApps = cfg.apps ++ lib.optionals cfg.gnomeApps.enable appsLib.gnome;

      allowedFor = name: groups: lib.filter (
        app:
        ((app.users or [ ]) == [ ] && (app.groups or [ ]) == [ ])
        || builtins.elem name (app.users or [ ])
        || lib.any (group: builtins.elem group (app.groups or [ ])) groups
      ) effectiveApps;

      baseApps = lib.filter (app: (app.users or [ ]) == [ ] && (app.groups or [ ]) == [ ]) effectiveApps;

      userApps = lib.listToAttrs (
        map (
          name: lib.nameValuePair name (allowedFor name (config.users.users.${name}.extraGroups or [ ]))
        ) (lib.filter (name: config.users.users.${name}.isNormalUser or false) (builtins.attrNames config.users.users))
      );

      configLib = import ../../lib/mk-config.nix {
        inherit lib pkgs font;
        colors = config.lib.stylix.colors;
        apps = effectiveApps;
        inherit (cfg) osk rotation waybar notifications drawer powerMenu lock screenshot clipboard idleLock;
      };

      icons = import ../../lib/mk-icons.nix {
        inherit lib pkgs;
        duxIconsSrc = inputs.dux-icons;
        palette = configLib.palette;
        apps = effectiveApps;
      };

      drawer = import ../../lib/mk-drawer.nix {
        inherit lib pkgs;
        apps = baseApps;
        inherit userApps;
        duxIconsTheme = icons.theme;
        drawerCssFile = configLib.files.drawerCssFile;
        inherit (cfg.drawer) columns iconSize;
        palette = configLib.palette;
      };

      linker = import ../../lib/mk-linker.nix {
        inherit lib pkgs;
        configLinks = configLib.configLinks;
      };

      mango = inputs.mangowm.packages.${pkgs.stdenv.hostPlatform.system}.mango.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [ ../../patches/mango-touch-overview.patch ];
      });
      wvkbd = inputs.wvkbd.packages.${pkgs.stdenv.hostPlatform.system}.default;

      helpers = import ../../lib/mk-packages.nix {
        inherit lib pkgs wvkbd mango drawer;
        palette = configLib.palette;
      };

      extraPackages =
        [
          pkgs.waybar
          pkgs.swaynotificationcenter
          drawer
          helpers.polkitAgent
          helpers.osk
          helpers.oskToggle
          helpers.screenshot
          helpers.clipboard
          helpers.close
          helpers.rotation
          helpers.lock
          helpers.powerMenu
          pkgs.nwg-drawer
          pkgs.wlogout
          pkgs.gtklock
          pkgs.wofi
          pkgs.cliphist
          pkgs.wl-clipboard
          pkgs.wl-clip-persist
          pkgs.grim
          pkgs.slurp
          pkgs.satty
          pkgs.swaybg
          pkgs.nerd-fonts.symbols-only
          wvkbd
          pkgs.iio-sensor-proxy
          pkgs.wlr-randr
          pkgs.polkit_gnome
          icons.theme
        ]
        ++ lib.optional (cfg.idleLock.enable || cfg.lock.enable) pkgs.swayidle
        ++ map (app: app.package) baseApps;

      session = import ../../lib/mk-session.nix {
        inherit lib pkgs mango;
        configLinker = linker;
        inherit extraPackages;
      };
    in
    {
      imports = [
        self.modules.nixos.obunny-desktop-options
      ];

      config = lib.mkIf cfg.enable {
        stylix = lib.mkIf cfg.stylix.enable {
          enable = lib.mkDefault true;
          base16Scheme = lib.mkDefault theme.cupcake;
          image = lib.mkDefault configLib.wallpaperFile;
          polarity = lib.mkDefault "light";

          fonts.sansSerif.name = lib.mkDefault theme.font;
          fonts.sansSerif.package = lib.mkDefault pkgs.nunito;
          fonts.serif.name = lib.mkDefault theme.font;
          fonts.serif.package = lib.mkDefault pkgs.nunito;

          icons.enable = lib.mkDefault true;
          icons.package = lib.mkDefault icons.theme;
          icons.dark = lib.mkDefault "dux-icons";
          icons.light = lib.mkDefault "dux-icons";
        };

        fonts.packages = [ pkgs.nerd-fonts.symbols-only ];

        environment.systemPackages = [
          mango
          session.sessionScript
          linker
          icons.theme
          pkgs.adw-gtk3
        ] ++ extraPackages;

        systemd.user.services.obunny-config = {
          description = "Link the Obunny desktop configuration into the user config directory";
          wantedBy = [ "basic.target" ];
          before = [ "systemd-tmpfiles-setup.service" ];
          unitConfig.DefaultDependencies = false;
          startLimitIntervalSec = 60;
          startLimitBurst = 3;
          serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
            ExecStart = "${linker}/bin/obunny-config";
          };
          restartTriggers = lib.attrValues configLib.configLinks ++ [ configLib.wallpaperFile ];
        };

        services.displayManager.sessionPackages = [ session.sessionPackage ];
        services.displayManager.defaultSession = lib.mkDefault "obunny";
        services.displayManager.gdm.enable = lib.mkDefault cfg.greeter.enable;

        programs.dconf.enable = lib.mkDefault true;
        programs.dconf.profiles.gdm.databases = lib.optional cfg.greeter.enable {
          settings = {
            "org/gnome/desktop/interface" = {
              gtk-theme = "adw-gtk3";
              color-scheme = "prefer-light";
              font-name = "${font} 11";
              document-font-name = "${font} 11";
              icon-theme = "dux-icons";
            };
            "org/gnome/desktop/background" = {
              picture-uri = "file://${configLib.wallpaperFile}";
              picture-uri-dark = "file://${configLib.wallpaperFile}";
              picture-options = "zoom";
            };
            "org/gnome/login-screen" = {
              disable-user-list = false;
            };
          };
        };

        xdg.portal = {
          enable = lib.mkDefault true;
          wlr.enable = lib.mkDefault true;
          wlr.settings.screencast = {
            chooser_type = "simple";
            chooser_cmd = "${pkgs.wlr-utils}/bin/wlr-chooser";
          };
          extraPortals = with pkgs; [
            xdg-desktop-portal-wlr
            xdg-desktop-portal-gtk
          ];
          config.common.default = lib.mkDefault [ "wlr" "gtk" ];
        };

        security.polkit.enable = lib.mkDefault true;
        security.pam.services.gtklock = lib.mkIf cfg.lock.enable { };
        programs.xwayland.enable = lib.mkDefault true;
        services.graphical-desktop.enable = lib.mkDefault true;
        hardware.sensor.iio.enable = lib.mkIf cfg.rotation.enable (lib.mkDefault true);

        xdg.mime.defaultApplications = lib.mkIf cfg.gnomeApps.enable {
          "inode/directory" = lib.mkDefault [ "org.gnome.Nautilus.desktop" ];
          "text/plain" = lib.mkDefault [ "org.gnome.TextEditor.desktop" ];
        };
      };
    };
}
