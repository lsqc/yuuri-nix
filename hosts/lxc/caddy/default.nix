{
  ...
}:
{
  imports = [
    ./caddy.nix
    ./go-away.nix
  ];

  networking = {
    firewall.allowedTCPPorts = [
      22
      80
      443
      6666
    ];
  };
}
