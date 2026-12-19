{ config, ... }:

{
  hardware.graphics = {
    enable = true;
    enable32Bit = true; # 32-bit Wine / Steam games
    extraPackages32 = [ config.hardware.nvidia.package.lib32 ];
  };

  # "modesetting" drives the Intel iGPU, "nvidia" the dGPU. Both are needed
  # for offload mode to let the dGPU sleep.
  services.xserver.videoDrivers = [ "modesetting" "nvidia" ];

  hardware.nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    open = false; # legacy_580 supports pre-Turing cards only via the closed module
    modesetting.enable = true;
    powerManagement.enable = true;
    nvidiaSettings = true;

    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
        offloadCmdMainProgram = "prime-run";
      };
      intelBusId = "PCI:0@0:2:0";
      nvidiaBusId = "PCI:2@0:0:0";
    };
  };
}
