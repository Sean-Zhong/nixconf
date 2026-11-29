{ pkgs, pkgsUnstable, ... }:

{
  home.packages = with pkgs; [
    pkgsUnstable.bolt-launcher
    pkgsUnstable.vesktop
  ];
}
