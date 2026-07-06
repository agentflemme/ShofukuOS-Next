{ pkgs, envycontrol, ... }:
{
  environment.systemPackages = with pkgs; [

    # custom
    (pkgs.python3Packages.buildPythonApplication {
      pname = "envycontrol";
      version = "3.5.2";
      
      # Use the source code directly from your flake input
      src = envycontrol; 

      # Forces nixpkgs to use setuptools build configuration
      format = "setuptools"; 

      # Re-use setup.py dependencies safely
      nativeBuildInputs = [ pkgs.python3Packages.setuptools ];
      
      # EnvyControl requires root privileges to rewrite system display configs
      doCheck = false; 
    })

    # Generic utilities
    nushell
    git
    unzip
    wget
    libgcc
    gcc
    clinfo
    libva-utils
    rar
    killall
    dnsmasq
    pciutils
    usbutils
    nixfmt
    powercap
    lm_sensors

    # Tools
    fastfetch
    ghostty
    btop
    sops

    # Browsers
    firefox
    ungoogled-chromium

    # Gaming
    lact
    heroic
    discord
    protonplus
    protontricks
    gamescope
    goverlay
    mangohud
    gamemode
    moonlight-qt
    vulkan-tools
    samira
    wine
    lsfg-vk-ui
    lsfg-vk
    nvtopPackages.nvidia

    # Coding
    antigravity
    vscode

    # Discussion
    discord

    # Media
    spotify
    mpv
    vlc
    obs-studio

    # Misc
    qbittorrent
    dbeaver-bin
    llmfit
    lsfg-vk-ui
    kubernetes-helm
    kompose
    kubectl
  ];

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  programs.coolercontrol = {
    enable = true;
  };
}
