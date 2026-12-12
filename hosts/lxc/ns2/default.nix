{
  ...
}:
{
  imports = [
    ../../../common/dns/knot.nix
  ];

  networking.firewall = {
    allowedTCPPorts = [
      22
      53
    ];
    allowedUDPPorts = [ 53 ];
  };
}
