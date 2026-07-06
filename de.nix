{ settings, pkgs, ... }:

{
  "KDE" = {
    services.displayManager.sddm.enable = true;
    services.displayManager.sddm.wayland.enable = true;
    services.desktopManager.plasma6.enable = true;
  };

  "GNOME" = {
    services.displayManager.gdm.enable = true;
    services.desktopManager.gnome.enable = true;
  };

  "HYPRLAND" = {
    services.hyprland.enable = true;
    withUWSM = true;
    xwayland.enable = true;
    environment.sessionVariables = {
      NIXOS_OZONE_WL = "1";
      MOZ_ENABLE_WAYLAND = "1";
      MOZ_XDG_DESKTOP_PORTAL = "1";
    };
    programs.hyprpaper.enable = true;
    programs.hyprlock.enable = true;
    programs.hypridle.enable = true;
    programs.wofi.enable = true;

    xdg.portal = {
      enable = true;
      xdgOpenUsePortal = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
        xdg-desktop-portal-hyprland
      ];
    };
  };

  "CINNAMON" = {
    services.displayManager.lightdm.enable = true;
    services.desktopManager.cinnamon.enable = true;
  };
}
."${settings.general.desktopEnvironment}" or (abort "Invalid Desktop Environment")
