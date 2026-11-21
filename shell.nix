{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    eza
    bat
    fzf
    zoxide
  ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history = {
      size = 32768;
      save = 32768;
      ignoreDups = true;
      ignoreSpace = true;
      share = true;
    };

    shellAliases = {
      ls = "eza --header --icons=auto";
      lsa = "ls -a";
      lt = "eza --tree --level=3 --icons --git";
      lta = "lt -a";
      lls = "eza --header --long --icons=auto";
      llsa = "lls -a";
      llt = "eza --tree --level=3 --long --icons --git";
      llta = "llt -a";
      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";
      btw = "echo I use nixOS btw";
      nrs = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#hyprnix";
      ncg = "nix-collect-garbage -d && sudo nix-collect-garbage -d";
      vim = "nvim";
      cat = "bat";
      tm = "tmux";
      yz = "yazi";

      # Git Utilities
      g = "git";
      gcm = "git commit -m";
      gcam = "git commit -a -m";
      gcad = "git commit -a --amend";
      lg = "lazygit";

      # NBTrackr
      nbb = "NIXPKGS_ALLOW_UNFREE=1 nix-shell -p \"(python3.withPackages (ps: with ps; [ requests pyqt5 pyside6 pillow tkinter ps.\\\"sseclient-py\\\" ]))\" steam-run --run \"printf '1\\n' | steam-run \\\$(which python3) /home/mani/nixos-dotfiles/config/waywall/resources/NBTrackr-imgpin-v2.7.0/NBTrackr-imgpin.py\"";
    };

    initContent = ''
      if [ -f "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh" ]; then
        . "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh"
      fi

      autoload -U up-line-or-beginning-search
      autoload -U down-line-or-beginning-search
      zle -N up-line-or-beginning-search
      zle -N down-line-or-beginning-search

      bindkey "^[[A" up-line-or-beginning-search
      bindkey "^[[B" down-line-or-beginning-search
      bindkey "^[OA" up-line-or-beginning-search
      bindkey "^[OB" up-line-or-beginning-search
      [[ -n "$key[Up]" ]] && bindkey "$key[Up]" up-line-or-beginning-search
      [[ -n "$key[Down]" ]] && bindkey "$key[Down]" down-line-or-beginning-search

      n() {
        if [ "$#" -eq 0 ]; then command nvim . ; else command nvim "$@"; fi
      }

      gcr() {
        cd ~/nixos-dotfiles || exit 1
        git fetch origin
        git reset --hard origin/main
        cd ~/
        nrs
        hyprctl reload
      }
    '';

    profileExtra = ''
      if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
          exec start-hyprland
      fi
    '';
  };

  programs.readline = {
    enable = true;
    variables = {
      meta-flag = "on";
      input-meta = "on";
      output-meta = "on";
      convert-meta = "off";
      completion-ignore-case = "on";
      completion-prefix-display-length = 2;
      show-all-if-ambiguous = "on";
      show-all-if-unmodified = "on";
      mark-symlinked-directories = "on";
      match-hidden-files = "off";
      page-completions = "off";
      completion-query-items = 200;
      visible-stats = "on";
      skip-completed-text = "on";
      colored-stats = "on";
      menu-complete-display-prefix = "on";
    };
    bindings = {
      "\\e[A" = "history-search-backward";
      "\\e[B" = "history-search-forward";
      "\\e[C" = "forward-char";
      "\\e[D" = "backward-char";
      "TAB" = "menu-complete";
      "\\e[Z" = "menu-complete-backward";
    };
  };

  home.sessionVariables = {
    SUDO_EDITOR = "$EDITOR";
    BAT_THEME = "ansi";
    MANROFFOPT = "-c";
    MANPAGER = "sh -c 'col -bx | bat -l man -p'";
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    options = [ "--cmd cd" ];
  };
}
