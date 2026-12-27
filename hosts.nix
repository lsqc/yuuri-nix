let
  prefixes = import ./common/networking/prefixes.nix;
in
with prefixes;
{
  other = {
    resolver = {
      ip = "${services.literal}::10";
    };

    dn42 = {
      ip = "${services.literal}::d42";
    };

    create = {
      ip = "${services.literal}::42";
    };

  };

  lxc = {
    caddy = {
      ip = "${services.literal}::6d";
      dn42-ip = "${dn42.literal}::10";
    };

    forgejo = {
      ip = "${services.literal}::f30";
    };

    kanidm = {
      ip = "${services.literal}::41d";
    };

    velocity = {
      ip = "${services.literal}::40";
    };

    monitoring = {
      ip = "${services.literal}::37";
    };

    minecraft = {
      ip = "${services.literal}::41";
    };

    jellyfin = {
      ip = "${services.literal}::31f1";
    };

    forgejo-runner = {
      ip = "${services.literal}::111";
    };

    murmur = {
      ip = "${services.literal}::1312";
    };

    ns1 = {
      ip = "${services.literal}::53";
      dn42-ip = "${dn42.literal}:53::1";
    };

    ns2 = {
      ip = "${services.literal}::54";
      dn42-ip = "${dn42.literal}:53::2";
    };
  };

  vm = { };
}
