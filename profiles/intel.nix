{ config, pkgs, lib, ... }:
{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  boot.kernelModules = [ "i915" ];
}
