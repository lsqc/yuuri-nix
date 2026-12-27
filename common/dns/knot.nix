{
  inputs,
  pkgs,
  hosts,
  ...
}:

let
  zones = [
    "yuuri.ip.nya.vodka"
    "nya.dn42"
    "7.6.9.3.0.2.4.0.2.4.d.f.ip6.arpa"
  ];
  dns = inputs.dns;
in
{
  services.knot = {
    enable = true;
    settings = {
      server = {
        listen = [
          "::@53"
        ];
        user = "knot";
      };

      remote = [
        {
          id = "ns2";
          address = "${hosts.lxc.ns2.ip}@53";
        }
      ];

      log = [
        {
          target = "stderr";
          any = "debug";
        }
      ];

      acl = [
        {
          id = "acl_transfer";
          action = "transfer";
          address = [ "${hosts.lxc.ns2.ip}/128" ];
        }
        {
          id = "acl_notify";
          action = "notify";
          address = [ "${hosts.lxc.ns2.ip}" ];
        }
        {
          id = "acl_query";
          action = "query";
          address = [ "0.0.0.0/0" ];
        }
      ];

      template = [
        {
          id = "default";
          file = "%d.zone";
          storage = "/var/lib/knot/zones";
          dnssec-signing = "on";
          dnssec-policy = "default";
          semantic-checks = "on";
        }
      ];

      policy = [
        {
          id = "default";
          algorithm = "ECDSAP256SHA256";
          ksk-size = 256;
          zsk-size = 256;
          zsk-lifetime = "30d";
          ksk-lifetime = "365d";
          propagation-delay = "1h";
          rrsig-lifetime = "14d";
          rrsig-refresh = "7d";
          reproducible-signing = "on";
        }
      ];

      zone = map (zone: {
        domain = zone;
        acl = [
          "acl_transfer"
          "acl_query"

        ];
        file = pkgs.writeText "${zone}.zone" (
          dns.lib.toString zone (import ./zones/${zone}.nix { inherit hosts; })
        );
        template = "default";
        dnssec-signing = "on";
        dnssec-policy = "default";
        journal-content = "all";
        zonefile-load = "difference-no-serial";
        notify = "ns2";
      }) zones;
      # domain = "yuuri.ip.nya.vodka";
      #   acl = [
      #     "acl_transfer"
      #     "acl_query"
      #   ];
      #   file = "/var/lib/knot/zones/example.com.zone";
      #   template = "default";
      #   dnssec-signing = "on";
      #   dnssec-policy = "default";
      #   journal-content = "all";
      #   zonefile-load = "difference-no-serial";
      #   notify = "slave1";
      # }

    };
  };
}
