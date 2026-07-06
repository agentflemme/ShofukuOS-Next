{
  config,
  settings,
  lib,
  pkgs,
  ...
}:

let
  bit = b: if b then "1" else "0";
  kernelKey = "${bit settings.hardware.isAMDCPUGen7Plus}_${bit settings.hardware.CompileLTO}";

  # Support GPUModel as a single string or a list of strings
  rawGpuModels = if settings.hardware ? GPUModel then settings.hardware.GPUModel else [ ];
  gpuModels =
    if builtins.isList rawGpuModels then
      rawGpuModels
    else if builtins.isString rawGpuModels then
      [ rawGpuModels ]
    else
      [ ];

  hasNvidia = builtins.elem "NVIDIA" gpuModels;
  hasAmd = builtins.elem "AMD" gpuModels;
  hasIntel = builtins.elem "INTEL" gpuModels;
in

{
  # Kernel configs
  boot.kernelParams =
    if (hasAmd && (settings.hardware.EnableOverdrive or false)) then
      [
        "amdgpu.ppfeaturemask=0xffffffff"
        "mitigations=off"
        "split_lock_detect=off"
        "amd_pstate=active"
        "amdgpu.gpu_recovery=1"
        "nowatchdog"
        "console=tty1"
      ]
    else
      [
        "nowatchdog"
        "console=tty1"
      ];

  boot.kernelPackages =
    {
      "1_1" = pkgs.linuxPackagesFor pkgs.cachyosKernels.linux-cachyos-latest-lto-zen4;
      "1_0" = pkgs.linuxPackagesFor pkgs.cachyosKernels.linux-cachyos-latest-zen4;
      "0_1" = pkgs.linuxPackagesFor pkgs.cachyosKernels.linux-cachyos-latest-lto;
      "0_0" = pkgs.linuxPackagesFor pkgs.cachyosKernels.linux-cachyos-latest;
    }
    .${kernelKey};

  boot.kernelModules = [
    "iscsi_tcp"
    "dm_crypt"
    "coretemp"
  ];

  # GPU Config
  services.xserver.videoDrivers =
    let
      drivers = (lib.optional hasNvidia "nvidia") ++ (lib.optional hasAmd "amdgpu");
    in
    if drivers == [ ] then [ "modesetting" ] else drivers;

  hardware = lib.mkMerge [
    # Logic for AMD or INTEL
    (lib.mkIf (hasAmd || hasIntel) {
      graphics.enable = true;
      graphics.enable32Bit = true;
    })

    # Logic for NVIDIA
    (lib.mkIf hasNvidia {
      nvidia = {
        open = false;
        modesetting.enable = true;
        nvidiaSettings = true;
        package = config.boot.kernelPackages.nvidiaPackages.stable;
      };
      nvidia-container-toolkit.enable = true;
      graphics.enable = true;
      graphics.enable32Bit = true;
    })

    # Optimus logic
    (lib.mkIf settings.optimus.enable {
      nvidia.prime = if settings.optimus.optimusLayout == "1" then {
        sync.enable = true;
        intelBusId = settings.optimus.intelBusId;
        nvidiaBusId = settings.optimus.nvidiaBusId;
      } else if settings.optimus.optimusLayout == "2" then {
        sync.enable = true;
        amdBusId = settings.optimus.amdBusId;
        nvidiaBusId = settings.optimus.nvidiaBusId;
      } else { };
    })
  ];

  powerManagement = {
    enable = true;
    powertop.enable = true;
  };

  #zram config
  boot.kernel.sysctl = {
    "vm.swappiness" = 10; 
    "vm.vfs_cache_pressure" = 50;
    "vm.max_map_count" = 2147483642; 
  };
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
    priority = 100;
  };
}
