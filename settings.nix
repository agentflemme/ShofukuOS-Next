{
  general = {
    username = "agentflemme";
    # If you want, you can add a suffix to the hostname. ex: ShofukuOS-laptop
    hostnameSuffix = "laptop";
    locale = "fr_FR.UTF-8";
    timeZone = "Europe/Paris";
    keyMap = "fr";
    # KDE / GNOME / HYPRLAND / CINNAMON
    desktopEnvironment = "KDE";
    enableFlatpaks = true;
  };

  hardware = {
    # If using anything older than generation 7000 OR any Intel CPUs, choose false.
    isAMDCPUGen7Plus = false;
    #LTO takes more time to compile, but should get more performance
    CompileLTO = false;
    # AMD/NVIDIA/INTEL
    GPUModel = [
      "NVIDIA"
      "INTEL"
    ];
    # Enable Overclocking Support. AMD ONLY. Will also add kernel parameters accordingly.
    EnableOverdrive = false;
  };

  # This section is only needed for Hybrid Graphics (Intel/AMD + NVIDIA). If you don't have that, just disable it.
  optimus = {
    enable = true;
    # 1=intel+nvidia, 2=amd+nvidia
    optimusLayout = "1";
    # In your terminal, run "lspci -nn | grep -i vga" to find these IDs.
    intelBusId = "PCI:0@0:2:0";
    nvidiaBusId = "PCI:1@0:0:0";
  };

  virtualization = {
    enablePodman = true;
    enableKVM = true;
  };

}
