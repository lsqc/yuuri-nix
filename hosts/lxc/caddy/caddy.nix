{
  hostConfig,
  inputs,
  hosts,
  ...
}:

let
  prefixes = import ../../../common/networking/prefixes.nix;

  dn42-whitelist = ''
    @dn42 not remote_ip ${prefixes.dn42-public.cidr}
    handle @dn42 {
      respond "This service can only be accessed from the dn42 network" 403
    }
  '';
  ip-whitelist = ''
    @blocked not remote_ip ${prefixes.base.cidr}
    handle @blocked {
      respond "Forbidden" 403
    }
  '';

  handle-logo = path: ''
    handle ${path} {
      root * ${../../../assets}
      rewrite * /yuuri.svg
      file_server
    }
  '';
in
{
  services.caddy = {
    enable = true;
    globalConfig = ''
      metrics
    '';

    virtualHosts = {
      ":6666" = {
        extraConfig = ''
          bind [${hostConfig.ip}]
          metrics
        '';
      };

      "git.nya.vodka" = {
        extraConfig = ''
          handle {
            reverse_proxy http://[::1]:1443 {
              header_up Host git.nya.vodka
            }
          }
          # handle {
          #   reverse_proxy http://[${hosts.lxc.forgejo.ip}]:${toString inputs.self.nixosConfigurations.forgejo.config.services.forgejo.settings.server.HTTP_PORT}
          # }

          ${handle-logo "/assets/img/logo.svg"}
        '';
      };

      "id.nya.vodka" = {
        extraConfig = ''
          handle {
            reverse_proxy https://${toString inputs.self.nixosConfigurations.kanidm.config.services.kanidm.server.settings.bindaddress} {
              header_up X-Real-IP {remote_host}
              header_up X-Forwarded-For {remote_host}
              header_up X-Forwarded-Proto {scheme}
              transport http {
                tls_insecure_skip_verify
              }
            }
          }

          ${handle-logo "/pkg/img/logo.svg"}
          ${handle-logo "/pkg/img/logo-square.svg"}
          ${handle-logo "/pkg/img/favicon.svg"}
        '';
      };

      "grafana.yuuri.nya.vodka" = {
        extraConfig = ''
          handle {
            reverse_proxy http://[${hosts.lxc.monitoring.ip}]:${toString inputs.self.nixosConfigurations.monitoring.config.services.grafana.settings.server.http_port}
          }
        '';
      };

      "ntfy.yuuri.nya.vodka" = {
        extraConfig = ''
          ${ip-whitelist}
          handle {
            reverse_proxy http://[${hosts.lxc.monitoring.ip}]:5005
          }
        '';
      };

      "jellyfin.yuuri.nya.vodka" = {
        extraConfig = ''
          ${ip-whitelist}
          handle {
            reverse_proxy http://[${hosts.lxc.jellyfin.ip}]:8096
          }
        '';
      };

      "λ.nya.vodka" = {
        extraConfig = ''
          handle {
            root /var/www/lambda
            file_server {
              browse ${./custom.template}
            }
          }
        '';
      };

      "nya.dn42" = {
        extraConfig = ''
          ${dn42-whitelist}
          handle {
            respond "OK" 200
          }
        '';
      };
    };
  };
}
