{ config, lib, pkgs, inputs, ... }:

let
  dots = "${config.home.homeDirectory}/.dotfiles";
  link = path: config.lib.file.mkOutOfStoreSymlink "${dots}/${path}";
in
{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  xresources.properties = {
    "Xcursor.size" = 16;
    "Xft.dpi" = 172;
  };
  

  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    pulseaudio
    pavucontrol
    fastfetch
    fd
    syncthing
    direnv
    delta
    gnumake
    ripgrep
    cmake
    gcc
    nodejs
    unzip
    btop
    killall
    starship
    neovim
    eza
    trash-cli
    lazygit
    tmux
    tree-sitter
    fzf
    emacs
    hunspell
    android-studio
    discord
    spotify
    kitty
    nautilus
    scrcpy
    ncdu
    (callPackage ../modules/findproject.nix { src = inputs.findproject-src; })
  ];

  fonts.fontconfig.enable = true;

  services.syncthing = {
    enable = true;
  };

  programs.noctalia = {
    enable = true;

    settings = {
      theme = {
        mode = "dark";
        source = "wallpaper";
        builtin = "Ayu";
      };

      shell = {
        panel = {
          launcher_position = "top_center";
        };
        launcher = {
          compact = true;
          default_view = "all";
          fetch_exchange_rates = false;
          track_usage = false;
        };
      };

      bar = {
        default = {
          center = [ "group:g3" "clipboard" "control-center" ];
          end = [ "tray" "group:g2" "session" ];
          font_scale = 1.25;
          margin_ends = 0;
          padding = 20;
          position = "left";
          radius_bottom_left = 0;
          radius_bottom_right = 10;
          radius_top_left = 0;
          radius_top_right = 10;
          start = [ "launcher" "group:g1" ];
          thickness = 42;
          widget_spacing = 16;

          capsule_group = [
            {
              accordion = false;
              accordion_direction = "end";
              border_width = 1.0;
              enabled = true;
              fill = "surface_container";
              id = "g1";
              members = [ "workspaces" ];
              opacity = 1.0;
              padding = 6.0;
            }
            {
              accordion = false;
              accordion_direction = "end";
              border_width = 1.0;
              enabled = true;
              fill = "surface_container";
              id = "g2";
              members = [ "brightness" "volume" "bluetooth" "network" "battery" ];
              opacity = 1.0;
              padding = 10.0;
              widget_spacing = 10;
            }
            {
              accordion = false;
              accordion_direction = "end";
              border_width = 1.0;
              enabled = true;
              fill = "surface_container";
              id = "g3";
              members = [ "date" "clock" "notifications" ];
              opacity = 1.0;
              padding = 10.0;
              widget_spacing = 16;
            }
          ];
        };
      };

      wallpaper = {
        enabled = true;
        default.path = "/home/michael/Pictures/Wallpapers/pexels-roman-kirienko-67502392-9906079.jpg";
      };

      lockscreen = {
        transition = [ "pixel" ];
      };

      widget = {
        battery = {
          display_mode = "graphic";
          font_scale = 0.8;
          show_label = false;
        };

        bluetooth = {
          scale = 1.25;
        };

        brightness = {
          scale = 1.25;
          show_label = false;
        };

        clock = {
          scale = 0.8;
        };

        date = {
          scale = 0.8;
          vertical_format = "{:%d %b}";
        };

        network = {
          scale = 1.25;
          show_label = false;
        };

        volume = {
          scale = 1.25;
          show_label = false;
        };

        workspaces = {
          active_pill_size = 2.3000000000000003;
          show_labels = false;
        };
      };
    };
  };

  programs.firefox = {
    enable = true;

    policies = {
      AIControls.Default = {
        Value = "blocked";
        Locked = true;
      };
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisableFirefoxAccounts = true;
      PasswordManagerEnabled = false;
      DisableMasterPasswordCreation = true;
      OfferToSaveLogins = false;

      FirefoxHome = {
        SponsoredTopSites = false;
        Locked = true;
      };

      UserMessaging = {
        SkipOnboarding = true;
      };

      ExtensionSettings = let
        moz = short: "https://addons.mozilla.org/firefox/downloads/latest/${short}/latest.xpi";
      in {
        # "*".installation_mode = "blocked";

        "uBlock0@raymondhill.net" = {
          install_url       = moz "ublock-origin";
          installation_mode = "force_installed";
          updates_disabled  = true;
        };
      };
    };

    profiles.default = {
      isDefault = true;
      settings = {
        "sidebar.revamp" = true;
        "sidebar.verticalTabs" = true;
      };
    };
  };

  programs.git = {
    enable = true;
    settings.user = {
      name = "m-gail";
      email = "34513390+m-gail@users.noreply.github.com";
    };
    ignores = [
      ".envrc"
    ];
  };

  gtk = {
    enable = true;
    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };

    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };

    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };

  xdg.configFile."doom".source = link "config/doom/.config/doom";
  xdg.configFile."kitty".source = link "config/kitty/.config/kitty";
  xdg.configFile."zsh".source = link "config/zsh/.config/zsh";
  xdg.configFile."starship.toml".source = link "config/zsh/.config/starship.toml";
  xdg.configFile."niri".source = link "config/niri";
  xdg.configFile."findproject".source = link "config/findproject/.config/findproject";
  xdg.configFile."lazygit".source = link "config/lazygit/.config/lazygit";
  xdg.configFile."tmux".source = link "config/tmux/.config/tmux";
  xdg.configFile."nvim".source = link "config/vim/.config/nvim";
  home.file.".zshrc".source = link "config/zsh/.zshrc";
  home.file."Pictures/Wallpapers".source = link "wallpapers";

  home.activation.cloneDoom = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ ! -e "${config.xdg.configHome}/emacs" ]; then
      run ${pkgs.git}/bin/git clone --depth 1 https://github.com/doomemacs/core "${config.xdg.configHome}/emacs"
    fi
  '';

  home.stateVersion = "26.05";
}
