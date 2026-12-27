rec {
  base = rec {
    literal = "2a01:4f8:13a:f8";
    cidr = "${literal}00::/56";
  };

  services = rec {
    literal = "${base.literal}01";
    cidr = "${literal}::/64";
  };

  nat64 = rec {
    literal = "${base.literal}01:64";
    cidr = "${literal}::/96";
  };

  dn42 = rec {
    literal = "fd42:420:3967";
    cidr = "${literal}::/48";
  };

  dn42-public = rec {
    literal = "fd00";
    cidr = "${literal}::/8";
  };
}
