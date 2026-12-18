{
  config,
  hostConfig,
  lib,
  hosts,
  pkgs,
  ...
}:

{
  services.prometheus = {
    enable = true;

    scrapeConfigs = [
      {
        job_name = "node";
        static_configs = [
          {
            targets =
              (lib.mapAttrsToList (_: host: "[${host.ip}]:9092") hosts.lxc)
              ++ (lib.mapAttrsToList (_: host: "[${host.ip}]:9092") hosts.vm)
              ++ (lib.mapAttrsToList (_: host: "[${host.ip}]:9092") hosts.other);
          }
        ];
      }
      {
        job_name = "frr";
        metrics_path = "/metrics";
        static_configs = [
          {
            targets = [
              "[${hosts.other.dn42.ip}]:9342"
            ];
          }
        ];
      }
      {
        job_name = "caddy";
        metrics_path = "/metrics";
        static_configs = [
          {
            targets = [
              "[${hosts.lxc.caddy.ip}]:6666"
            ];
          }
        ];
      }
    ];

    ruleFiles = [
      (pkgs.writeText "alerts.yml" (
        builtins.toJSON {
          groups = [
            {
              name = "basic";
              rules = [
                {
                  alert = "InstanceDown";
                  expr = "up == 0";
                  for = "1m";
                  labels.severity = "critical";
                  annotations.summary = "{{ $labels.instance }} ({{ $labels.job }}) is down";
                }
                {
                  alert = "SystemdServiceFailed";
                  expr = ''node_systemd_unit_state{state="failed"} == 1'';
                  for = "1m";
                  labels.severity = "critical";
                  annotations.summary = "{{ $labels.name }} failed on {{ $labels.instance }}";
                }
              ];
            }
          ];
        }
      ))
    ];

    alertmanager = {
      enable = true;
      extraFlags = [ "--cluster.listen-address=" ];
      configuration = {
        route.receiver = "ntfy";
        receivers = [
          {
            name = "ntfy";
            webhook_configs = [
              {
                url = "http://[${hostConfig.ip}]:8111/hook";
                send_resolved = true;
              }
            ];
          }
        ];
      };
    };

    alertmanagers = [
      {
        static_configs = [
          { targets = [ "localhost:9093" ]; }
        ];
      }
    ];

    alertmanager-ntfy = {
      enable = true;
      extraConfigFiles = [ config.age.secrets.prometheus-alertmanager-ntfy.path ];
      settings = {
        http.addr = "[${hostConfig.ip}]:8111";
        ntfy = {
          baseurl = "http://[${hostConfig.ip}]:5005";
          notification.topic = "alerts";
        };
      };
    };
  };

  age.secrets.prometheus-alertmanager-ntfy = {
    file = ../../../secrets/prometheus-alertmanager-ntfy.age;
  };
}
