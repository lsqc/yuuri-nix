{
  config,
  ...
}:
{
  imports = [
    ./prometheus.nix
    ./grafana.nix
    ./ntfy.nix
  ];

  networking = {
    firewall.allowedTCPPorts = [
      config.services.grafana.settings.server.http_port
      5005
      22
    ];
  };
}
