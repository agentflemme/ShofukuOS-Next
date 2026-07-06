{ pkgs, settings, ... }: 

{
  #services.udev.extraRules = ''
  # Si le profil passe en mode PERFORMANCE : on applique le "Sweet Spot" (40W/48W)
  #SUBSYSTEM=="power_supply", ENV{POWER_SUPPLY_ONLINE}=="1", ATTR{current_now}=="performance", RUN+="${pkgs.powercap}/bin/powercap-set -p intel-rapl -z 0 -c 0 -l 40000000", RUN+="${pkgs.powercap}/bin/powercap-set -p intel-rapl -z 0 -c 1 -l 48000000"

  # Si le profil passe en mode BALANCED (Équilibré) : on applique le profil "Sécurité/Frais" (32W/40W)
  #SUBSYSTEM=="power_supply", ENV{POWER_SUPPLY_ONLINE}=="1", ATTR{current_now}=="balanced", RUN+="${pkgs.powercap}/bin/powercap-set -p intel-rapl -z 0 -c 0 -l 32000000", RUN+="${pkgs.powercap}/bin/powercap-set -p intel-rapl -z 0 -c 1 -l 40000000"

  # Si le profil passe en mode POWER-SAVER (Économie) : on bride à 20W pour le silence total
  #SUBSYSTEM=="power_supply", ATTR{current_now}=="power-saver", RUN+="${pkgs.powercap}/bin/powercap-set -p intel-rapl -z 0 -c 0 -l 20000000", RUN+="${pkgs.powercap}/bin/powercap-set -p intel-rapl -z 0 -c 1 -l 25000000"
  #';

  #systemd.services.lock-dell-powercap = {
  #  description = "Verrouiller les limites de puissance du CPU pour éviter le throttling Dell";
  #  wantedBy = [ "multi-user.target" ];
  #  after = [ "power-profiles-daemon.service" ];
  #  serviceConfig = {
  #    Type = "oneshot";
  #    ExecStart = [
  #      "${pkgs.powercap}/bin/powercap-set -p intel-rapl -z 0 -c 0 -l 40000000"
  #      "${pkgs.powercap}/bin/powercap-set -p intel-rapl -z 0 -c 1 -l 48000000"
  #    ];
  #    RemainAfterExit = true;
  #  };
  #};

  services.throttled = {
  enable = true;
  extraConfig = ''                                                                                                                                                                      /etc/throttled.conf                                                                                                                                                                                  
  [GENERAL]
  # Enable or disable the script execution
  Enabled: True
  # SYSFS path for checking if the system is running on AC power
  Sysfs_Power_Path: /sys/class/power_supply/AC*/online
  # Auto reload config on changes
  Autoreload: True

  ## Settings to apply while connected to Battery power
  [BATTERY]
  # Update the registers every this many seconds
  Update_Rate_s: 30
  # Max package power for time window #1
  PL1_Tdp_W: 29
  # Time window #1 duration
  PL1_Duration_s: 28
  # Max package power for time window #2
  PL2_Tdp_W: 44
  # Time window #2 duration
  PL2_Duration_S: 0.002
  # Max allowed temperature before throttling
  Trip_Temp_C: 85
  # Set cTDP to normal=0, down=1 or up=2 (EXPERIMENTAL)
  cTDP: 0
  # Disable BDPROCHOT (EXPERIMENTAL)
  Disable_BDPROCHOT: False

  ## Settings to apply while connected to AC power
  [AC]
  # Update the registers every this many seconds
  Update_Rate_s: 5
  # Max package power for time window #1
  PL1_Tdp_W: 42
  # Time window #1 duration
  PL1_Duration_s: 28
  # Max package power for time window #2
  PL2_Tdp_W: 48
  # Time window #2 duration
  PL2_Duration_S: 0.002
  # Max allowed temperature before throttling
  Trip_Temp_C: 95
  # Set HWP energy performance hints to 'performance' on high load (EXPERIMENTAL)
  # Uncomment only if you really want to use it
  # HWP_Mode: False
  # Set cTDP to normal=0, down=1 or up=2 (EXPERIMENTAL)
  cTDP: 0
  # Disable BDPROCHOT (EXPERIMENTAL)
  Disable_BDPROCHOT: True

  # All voltage values are expressed in mV and *MUST* be negative (i.e. undervolt)! 
  [UNDERVOLT.BATTERY]
  # CPU core voltage offset (mV)
  CORE: 0
  # Integrated GPU voltage offset (mV)
  GPU: 0
  # CPU cache voltage offset (mV)
  CACHE: 0
  # System Agent voltage offset (mV)
  UNCORE: 0
  # Analog I/O voltage offset (mV)
  ANALOGIO: 0

  # All voltage values are expressed in mV and *MUST* be negative (i.e. undervolt)!
  [UNDERVOLT.AC]
  # CPU core voltage offset (mV)
  CORE: 0
  # Integrated GPU voltage offset (mV)
  GPU: 0
  # CPU cache voltage offset (mV)
  CACHE: 0
  # System Agent voltage offset (mV)
  UNCORE: 0
  # Analog I/O voltage offset (mV)
  ANALOGIO: 0

  # [ICCMAX.AC]
  # # CPU core max current (A)
  # CORE: 
  # # Integrated GPU max current (A)
  # GPU: 
  # # CPU cache max current (A)
  # CACHE: 

  # [ICCMAX.BATTERY]
  # # CPU core max current (A)
  # CORE: 
  # # Integrated GPU max current (A)
  # GPU: 
  # # CPU cache max current (A)
  # CACHE: 
  '';
  };

  boot.kernelParams = [
    "nvidia-drm.modeset=1"
    # CRITICAL FOR GTX 1650: Disables the broken GSP firmware causing Wayland stutters
    "nvidia.nvreg_enablegpufirmware=0"
  ];

  # environment.sessionVariables = {
  # Force KWin à utiliser le GPU Nvidia (card1) en premier, puis Intel (card0)
  # (Vérifie dans /dev/dri/ si l'ordre est bien card1 pour nvidia et card0 pour intel, ou inversement)
  # KWIN_DRM_DEVICES = "/dev/dri/card1:/dev/dri/card0";
  
  # Optionnel : Règle un bug de triple buffering agressif de KWin avec Nvidia
  # KWIN_DRM_DISABLE_TRIPLE_BUFFERING = "1";
  # };
}