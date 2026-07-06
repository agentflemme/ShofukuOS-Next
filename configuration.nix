{
  config,
  settings,
  pkgs,
  ...
}:

{
  # Enable Flakes and unfree packages
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nixpkgs.config.allowUnfree = true;

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  nix.settings.download-buffer-size = 524288000;

  # Timezone & Localization
  time.timeZone = settings.general.timeZone;
  i18n.defaultLocale = settings.general.locale;
  console = {
    font = "Lat2-Terminus16";
    keyMap = settings.general.keyMap;
  };

  # GPG
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  # Users
  users.users."${settings.general.username}" = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
    ]
    ++ (if settings.virtualization.enablePodman then [ "podman" ] else [ ])
    ++ (if settings.virtualization.enableKVM then [ "libvirt" ] else [ ]);
    shell = pkgs.nushell;
  };

  virtualisation = {
    containers.enable = settings.virtualization.enablePodman || settings.virtualization.enableKVM;

    podman = {
      enable = settings.virtualization.enablePodman;
      dockerCompat = true;
      defaultNetwork.settings.dns_enabled = true; # Required for containers under podman-compose to be able to talk to each other.
    };

    libvirtd.enable = settings.virtualization.enableKVM;
  };

  # Nix
  nix.settings = {
    substituters = [
      "https://attic.xuyh0120.win/lantian"
      "https://cache.garnix.io"
    ];
    trusted-public-keys = [
      "lantian:EeAUQ+W+6r7EtwnmYjeVwx5kOGEBpjlBfPlzGlTNvHc="
      "cache.garnix.io:CTFPyKSLcx5RMJKfLo5EEPUObbA78b0YQ2DTCJXqr9g="
    ];
  };

  system.stateVersion = "25.11";
}
