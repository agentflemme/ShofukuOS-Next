{ settings, pkgs, lib, ... }:

{
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;

    ###########################################################################
    #      CUSTOM CONFIG - DO NOT USE UNLESS YOU KNOW WHAT YOU'RE DOING       #
    ###########################################################################

    #Changing sample rate to enable 192000
    extraConfig.pipewire.adjust-sample-rate = {
      "context.properties" = {
        "default.clock.rate" = 192000;
        "default.clock.allowed-rates" = [
          44100
          48000
          88200
          96000
          176400
          192000
          352800
          384000
        ];
        #"default.clock.quantum" = 32;
        "default.clock.min-quantum" = 32;
        #"default.clock.max-quantum" = 32;
      };
    };

    wireplumber.extraConfig."10-fiio-k11-r2r" = {
      "monitor.alsa.rules" = [
        {
          matches = [
            { "node.name" = "~alsa_output.usb-FIIO_FiiO_K11_R2R.*"; }
          ];
          actions = {
            update-props = {
              # This forces the hardware node to support the higher rates
              "audio.allowed-rates" = "44100,48000,88200,96000,176400,192000,352800,384000";
            };
          };
        }
      ];
    };

    #Making Jukebox interface
    extraConfig.pipewire."92-soundboard" = {
      "context.modules" = [
        {
          name = "libpipewire-module-loopback";
          args = {
            "node.description" = "Vsink";
            "node.rate" = 384000;
            "capture.props" = {
              "node.name" = "vsink";
              "media.class" = "Audio/Sink";
              "audio.position" = [
                "FL"
                "FR"
              ];
            };
            "playback.props" = {
              "node.name" = "soundboard_source";
              "media.class" = "Audio/Source";
              "audio.position" = [
                "FL"
                "FR"
              ];
              "node.passive" = true;
            };
          };
        }
      ];
    };
  };

  services.openssh = {
    enable = true;
    ports = [ 22 ];
    settings = {
      PasswordAuthentication = true;
      PermitRootLogin = "no";
      AllowUsers = [ "${settings.general.username}" ];
    };
  };

  services.thermald.enable = true;
  systemd.packages = [ pkgs.lact ];
  systemd.services.lactd.wantedBy = [ "multi-user.target" ];

  services.xserver.enable = true;
  security.rtkit.enable = true;
  services.printing.enable = true;
  services.dbus.enable = true;
  programs.dconf.enable = true;
  services.udisks2.enable = true;
  services.flatpak.enable = settings.general.enableFlatpaks;
}
