{ pkgs, settings, ... }:

{
  home.username = settings.general.username;
  home.homeDirectory = "/home/${settings.general.username}";

  home.sessionVariables = {
    QT_XDG_DIRS = 1; 
  };
  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  programs = {
    nushell = { 
      enable = true;
      # The config.nu can be anywhere you want if you like to edit your Nushell with Nu
      configFile.source = ./dotfiles/nushell/config.nu;
       shellAliases = {};
    };  

    carapace.enable = true;
    carapace.enableNushellIntegration = true;

    starship = { 
      enable = true;
      settings = {
        add_newline = true;
        
        # On définit l'ordre des éléments (le format)
        format = "[$username$hostname]($style) $directory$character";

        username = {
          show_always = true;
          style_user = "bold #a7037e";
          style_root = "bold red";
          format = "[$user]($style)";
        };

        hostname = {
          ssh_only = false; # Pour l'afficher même en local
          style = "bold #a7037e";
          format = "[@$hostname]($style)";
        };

        directory = {
          # "substitutions" ou "truncate" pour ne garder que le nom du dossier (basename)
          truncation_length = 1;
          style = "bold #7acc8d";
          fish_style_pwd_dir_length = 1; # Typique pour n'avoir que le dernier dossier
        };

        character = { 
          success_symbol = "[➜](bold green)";
          error_symbol = "[➜](bold red)";
        };
      };
    };
  };
  xdg.configFile."fastfetch".source = ./dotfiles/fastfetch;
  xdg.configFile."ghostty".source = ./dotfiles/ghostty;
  xdg.configFile."pipewire".source = ./dotfiles/pipewire;
  home.file."wallpapers".source = ./wallpapers;

  home.stateVersion = "23.11";
}