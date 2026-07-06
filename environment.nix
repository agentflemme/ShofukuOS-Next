{
  config,
  settings,
  pkgs,
  ...
}:

{
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  environment.variables = {
  };

}
