{ pkgs, ... }:

let
  recolorConfig = builtins.fromJSON ''
    {
        "colors": {
            "ACCENT_CARD": [
                "Card mode",
                "#E5E5E5",
                "#E5E5E5",
                "--accent-card"
            ],
            "ACCENT_DANGER": [
                "Danger",
                "#FF2A33",
                "#FF2A33",
                "--accent-danger"
            ],
            "ACCENT_NOTE": [
                "Note mode",
                "#D4D4D4",
                "#D4D4D4",
                "--accent-note"
            ],
            "BORDER": [
                "Border",
                "#333333",
                "#333333",
                "--border"
            ],
            "BORDER_FOCUS": [
                "Border (focused input)",
                "#E5E5E5",
                "#E5E5E5",
                "--border-focus"
            ],
            "BORDER_STRONG": [
                "Border (strong)",
                "#737373",
                "#737373",
                "--border-strong"
            ],
            "BORDER_SUBTLE": [
                "Border (subtle)",
                "#121212",
                "#121212",
                "--border-subtle"
            ],
            "BUTTON_BG": [
                "Button background",
                "#121212",
                "#121212",
                "--button-bg"
            ],
            "BUTTON_DISABLED": [
                "Button background (disabled)",
                "#333333",
                "#333333",
                "--button-disabled"
            ],
            "BUTTON_HOVER": [
                "Button background (hover)",
                "#262626",
                "#262626",
                [
                    "--button-gradient-start",
                    "--button-gradient-end"
                ]
            ],
            "BUTTON_HOVER_BORDER": [
                "Button border (hover)",
                "#D71921",
                "#D71921",
                "--button-hover-border"
            ],
            "BUTTON_PRIMARY_BG": [
                "Button Primary Bg",
                "#D71921",
                "#D71921",
                "--button-primary-bg"
            ],
            "BUTTON_PRIMARY_DISABLED": [
                "Button Primary Disabled",
                "#333333",
                "#333333",
                "--button-primary-disabled"
            ],
            "BUTTON_PRIMARY_GRADIENT_END": [
                "Button Primary Gradient End",
                "#B0131A",
                "#B0131A",
                "--button-primary-gradient-end"
            ],
            "BUTTON_PRIMARY_GRADIENT_START": [
                "Button Primary Gradient Start",
                "#D71921",
                "#D71921",
                "--button-primary-gradient-start"
            ],
            "CANVAS": [
                "Background",
                "#000000",
                "#000000",
                [
                    "--canvas",
                    "--bs-body-bg",
                    "--bs-body-bg"
                ]
            ],
            "CANVAS_CODE": [
                "Code editor background",
                "#121212",
                "#121212",
                "--canvas-code"
            ],
            "CANVAS_ELEVATED": [
                "Background (elevated)",
                "#121212",
                "#121212",
                "--canvas-elevated"
            ],
            "CANVAS_GLASS": [
                "Background (transparent text surface)",
                "#000000",
                "#000000",
                "--canvas-glass"
            ],
            "CANVAS_INSET": [
                "Background (inset)",
                "#121212",
                "#121212",
                "--canvas-inset"
            ],
            "CANVAS_OVERLAY": [
                "Background (menu & tooltip)",
                "#121212",
                "#121212",
                "--canvas-overlay"
            ],
            "FG": [
                "Text",
                "#E5E5E5",
                "#E5E5E5",
                [
                    "--fg",
                    "--bs-body-color",
                    "--bs-body-color"
                ]
            ],
            "FG_DISABLED": [
                "Text (disabled)",
                "#737373",
                "#737373",
                "--fg-disabled"
            ],
            "FG_FAINT": [
                "Text (faint)",
                "#737373",
                "#737373",
                "--fg-faint"
            ],
            "FG_LINK": [
                "Text (link)",
                "#FF2A33",
                "#FF2A33",
                "--fg-link"
            ],
            "FG_SUBTLE": [
                "Text (subtle)",
                "#A3A3A3",
                "#A3A3A3",
                "--fg-subtle"
            ],
            "FLAG_1": [
                "Flag 1",
                "#FF2A33",
                "#FF2A33",
                "--flag-1"
            ],
            "FLAG_2": [
                "Flag 2",
                "#D71921",
                "#D71921",
                "--flag-2"
            ],
            "FLAG_3": [
                "Flag 3",
                "#E5E5E5",
                "#E5E5E5",
                "--flag-3"
            ],
            "FLAG_4": [
                "Flag 4",
                "#D4D4D4",
                "#D4D4D4",
                "--flag-4"
            ],
            "FLAG_5": [
                "Flag 5",
                "#A3A3A3",
                "#A3A3A3",
                "--flag-5"
            ],
            "FLAG_6": [
                "Flag 6",
                "#8E8E93",
                "#8E8E93",
                "--flag-6"
            ],
            "FLAG_7": [
                "Flag 7",
                "#737373",
                "#737373",
                "--flag-7"
            ],
            "HIGHLIGHT_BG": [
                "Highlight background",
                "#262626",
                "#262626",
                "--highlight-bg"
            ],
            "HIGHLIGHT_FG": [
                "Highlight text",
                "#FFFFFF",
                "#FFFFFF",
                "--highlight-fg"
            ],
            "SCROLLBAR_BG": [
                "Scrollbar background",
                "#121212",
                "#121212",
                "--scrollbar-bg"
            ],
            "SCROLLBAR_BG_ACTIVE": [
                "Scrollbar background (active)",
                "#737373",
                "#737373",
                "--scrollbar-bg-active"
            ],
            "SCROLLBAR_BG_HOVER": [
                "Scrollbar background (hover)",
                "#262626",
                "#262626",
                "--scrollbar-bg-hover"
            ],
            "SELECTED_BG": [
                "Selected Bg",
                "#262626",
                "#262626",
                "--selected-bg"
            ],
            "SELECTED_FG": [
                "Selected Fg",
                "#FFFFFF",
                "#FFFFFF",
                "--selected-fg"
            ],
            "SHADOW": [
                "Shadow",
                "#000000",
                "#000000",
                "--shadow"
            ],
            "SHADOW_FOCUS": [
                "Shadow (focused input)",
                "#E5E5E5",
                "#E5E5E5",
                "--shadow-focus"
            ],
            "SHADOW_INSET": [
                "Shadow (inset)",
                "#000000",
                "#000000",
                "--shadow-inset"
            ],
            "SHADOW_SUBTLE": [
                "Shadow (subtle)",
                "#121212",
                "#121212",
                "--shadow-subtle"
            ],
            "STATE_BURIED": [
                "Buried",
                "#8E8E93",
                "#8E8E93",
                "--state-buried"
            ],
            "STATE_LEARN": [
                "Learn",
                "#D71921",
                "#D71921",
                "--state-learn"
            ],
            "STATE_MARKED": [
                "Marked",
                "#FFFFFF",
                "#FFFFFF",
                "--state-marked"
            ],
            "STATE_NEW": [
                "New",
                "#E5E5E5",
                "#E5E5E5",
                "--state-new"
            ],
            "STATE_REVIEW": [
                "Review",
                "#D4D4D4",
                "#D4D4D4",
                "--state-review"
            ],
            "STATE_SUSPENDED": [
                "Suspended",
                "#737373",
                "#737373",
                "--state-suspended"
            ]
        },
        "version": {
            "major": 3,
            "minor": 3
        }
    }
  '';

  ankiPackage = pkgs.anki.withAddons [
    (pkgs.ankiAddons.recolor.withConfig {
      config = recolorConfig;
    })
  ];

  ankiDesktopItem = pkgs.makeDesktopItem {
    name = "anki";
    desktopName = "Anki";
    genericName = "Flashcard Program";
    comment = "Intelligent spaced-repetition flashcards";
    exec = "${ankiPackage}/bin/anki %f";
    icon = "/home/mani/nixos-dotfiles/config/icons/anki.png";
    terminal = false;
    categories = [ "Education" ];
  };
in
{
  environment.systemPackages = [
    ankiPackage
    ankiDesktopItem
  ];

  environment.pathsToLink = [ "/share/applications" ];
  systemd.user.tmpfiles.rules = [
    "d /home/mani/.local/share/applications 0755 mani users -"
    "L+ /home/mani/.local/share/applications/anki.desktop - - - - ${ankiDesktopItem}/share/applications/anki.desktop"
  ];
}
