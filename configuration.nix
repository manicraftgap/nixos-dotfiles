{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./pkgs.nix
      ./sear.nix
      ./anki.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  networking.hostName = "hyprnix";
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.backend = "iwd";
  networking.networkmanager.wifi.powersave = false;
  services.resolved.enable = true;
  time.timeZone = "America/Chicago";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Enable OpenSSH service for emergency remote access/rebooting
  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = true;
    };
  };

  services.i2pd = {
    enable = true;
    settings = {
      httpproxy = {
        enabled = true;
        address = "127.0.0.1";
        port = 4444;
      };
    };
  };

  # Enable Magic SysRq so you can safely reboot using Alt + Fn + F6 / PrtSc
  boot.kernel.sysctl = {
    "kernel.sysrq" = 1;
  };

  swapDevices = [{
    device = "/swapfile";
    size = 16 * 1024;
  }];

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.logind.settings.Login = {
    HandleLidSwitch = "hibernate";
    HandlePowerKey = "ignore";
    HandlePowerKeyLongPress = "reboot";
  };

  fileSystems."/mnt/omarch" = {
    device = "/dev/disk/by-uuid/b0774602-1073-46fa-bf7e-ab998a110cbb";
    fsType = "luks";
    options = [
      "noauto"
      "x-gvfs-show"
      "x-udisks-auth"
    ];
  };

  services.ratbagd.enable = true;
  hardware.keyboard.qmk.enable = true;
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.devmon.enable = true;
  services.getty.autologinUser = "mani";
  hardware.uinput.enable = true;
  programs.zsh.enable = true;
  users.users."mani" = {
    isNormalUser = true;
    description = "mani";
    shell = pkgs.zsh;
    extraGroups = [ "networkmanager" "wheel" "input" "uinput" "vboxusers" ];
    packages = with pkgs; [];
  };

  virtualisation.virtualbox.host.enable = true;

  services.udev.extraRules = ''
    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3434", ATTRS{idProduct}=="0b10", MODE="0660", TAG+="uaccess", TAG+="udev-acl"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3367", ATTRS{idProduct}=="1978", MODE="0666"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3367", ATTRS{idProduct}=="1976", MODE="0666"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3367", ATTRS{idProduct}=="1966", MODE="0666"
  '';

  environment.etc."libinput/local-overrides.quirks".text = ''
    [Endgame Gear OP1 no debounce]
    MatchUdevType=mouse
    MatchVendor=0x3367
    MatchProduct=0x1978
    ModelBouncingKeys=1
  '';

  nixpkgs.config.allowUnfree = true;
  programs.hyprland.enable = true;
  programs.localsend.enable = true;

  programs.helium = {
    enable = true;
    flags = [
      "--ozone-platform-hint=auto"
    ];
  };

  services.oledctl.enable = true;

  services.power-profiles-daemon.enable = true;
  services.flatpak.enable = true;
  hardware.bluetooth.enable = true;

  environment.variables = {
    EDITOR = "nvim";
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # Optimized NVIDIA configuration for suspend/resume stability
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement = {
      enable = true;
      finegrained = false;
      };
    open = false;
  };

  programs.steam = {
    enable = true;
    package = pkgs.steamWithMillennium;
  };

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      libxkbcommon
      libXtst
      libX11
      libXext
      libXrender
      libXi
      libXt
      libXinerama
    ];
  };

  xdg.mime.defaultApplications = {
    "text/html" = "librewolf.desktop";
    "x-scheme-handler/http" = "librewolf.desktop";
    "x-scheme-handler/https" = "librewolf.desktop";
    "inode/directory" = "org.gnome.Nautilus.desktop";
  };

  environment.sessionVariables = {
    XCURSOR_THEME = "Bibata-Modern-Classic";
    XCURSOR_SIZE = "24";
    DEFAULT_BROWSER = "${pkgs.librewolf}/bin/librewolf";
    BROWSER = "${pkgs.librewolf}/bin/librewolf";
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.autoUpgrade.enable = false;
  system.stateVersion = "26.05";
}
