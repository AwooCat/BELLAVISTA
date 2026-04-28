{ ... }:
{
  programs.mangohud = {
    enable = true;
    settings = {
      fps = true;
      gpu_temp = true;
      gpu_power = true;
      cpu_temp = true;
    };
  };
}
