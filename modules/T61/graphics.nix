{ pkgs, ... }:

{
  # Enable graphics acceleration
  hardware.graphics.enable = true;

  # Graphics diagnostic utilities
  environment.systemPackages = with pkgs; [
    mesa-demos
  ];
}
