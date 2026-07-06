{
  config,
  settings,
  pkgs,
  ...
}:

{
  networking.networkmanager.enable = true;
  networking.wireless.enable = true;
  networking.hostName = "ShofukuOS-${settings.general.hostnameSuffix}";

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 22 ];
    allowedUDPPorts = [ ];
    trustedInterfaces = [ "virbr0" ];
  };
}
