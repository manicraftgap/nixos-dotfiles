{ config, pkgs, inputs, ... }:
let
  dotfiles = "${config.home.homeDirectory}/nixos-dotfiles/config";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;

  configs = {
    nvim = "nvim";
    tmux = "tmux";
    mpd = "mpd";
    rmpc = "rmpc";
    waybar = "waybar";
    walker = "walker";
    elephant = "elephant";
    NBTrackr = "NBTrackr";
    waywall = "waywall";
    hypr = "hypr";
    btop = "btop";
    mako = "mako";
    swaybg = "swaybg";
    swayosd = "swayosd";
    millennium = "millennium/millennium";
    yazi = "yazi";
    fastfetch = "fastfetch";
    # "gtk-3.0" = "gtk-3.0";
    # "gtk-4.0" = "gtk-4.0";
    "vesktop/themes" = "vesktop/themes";
  };
in
{
  imports = [
    ./shell.nix
    ./utilities.nix
    ./shortcuts.nix
    ./librewolf.nix
    ./librewolf-theme.nix
    ./prism.nix
    ./kitty.nix
    ./gtk.nix
    ./pi.nix
    ./posh.nix
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
  ];
  home.username = "mani";
  home.homeDirectory = "/home/mani";
  home.stateVersion = "26.11";

  services.flatpak = {
    enable = true;
    remotes = [
      {
        name = "flathub";
        location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
      }
    ];
    packages = [
      "org.vinegarhq.Sober"
      "io.mrarm.mcpelauncher"
    ];
    update.auto.enable = true;
  };

  programs.eza.enable = true;
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  services.mpd = {
    enable = true;
    musicDirectory = "/home/mani/Music";
    extraConfig = ''
      audio_output {
        type "pipewire"
        name "PipeWire Sound Server"
      }
    '';
  };

  xdg.configFile = builtins.mapAttrs
    (name: subpath: {
      source = create_symlink "${dotfiles}/${subpath}";
      recursive = true;
    })
    configs;

  home.file.".steam/steam/millennium/themes" = {
    source = create_symlink "${dotfiles}/millennium/themes";
    recursive = true;
  };

  # home.file.".local/share/Steam/steamapps/common/Hollow Knight" = {
  #   source = "/mnt/games/SteamLibrary/steamapps/common/Hollow Knight";
  # };

  xdg.dataFile."millennium/plugins" = {
    source = create_symlink "${dotfiles}/millennium/plugins";
    recursive = true;
  };

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    
    package = pkgs.quintom-cursor-theme;
    name = "Quintom_Ink";
    size = 24;
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };

  services.swayosd.enable = true;
  systemd.user.services.swayosd = {
    Unit = {
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };
  home.file.".java/.userPrefs/ninjabrainbot/prefs.xml" = {
    source = ./config/ninjabrainbot/prefs.xml;
    force = true;
  };
  home.packages = with pkgs; [
    yazi
    (pkgs.writeShellApplication 
    {
      name = "ns";
      runtimeInputs = with pkgs; [
        fzf
        nix-search-tv
      ];
      text = builtins.readFile "${pkgs.nix-search-tv.src}/nixpkgs.sh";
    })
  ];
}
