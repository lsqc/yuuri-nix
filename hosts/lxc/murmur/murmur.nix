{ pkgs, ... }:

{
  services.murmur = {
    enable = true;
    package = pkgs.murmur;

    openFirewall = true;
  };
}
