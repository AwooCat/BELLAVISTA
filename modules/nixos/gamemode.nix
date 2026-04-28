{ ... }:
{
  programs.gamemode = {
    enable = true;
    settings = {
      general = {
        renice = 10;
        ioprio = 0;
      };
      custom = {
        start = "nvidia-settings -a '[gpu:0]/GPUPowerMizerMode=1'";
        end = "nvidia-settings -a '[gpu:0]/GPUPowerMizerMode=2'";
      };
    };
  };
}
