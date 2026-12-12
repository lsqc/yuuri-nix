{
  hosts,
  pkgs,
  ...
}:

let
  prefixes = import ../../../common/networking/prefixes.nix;
  format-yaml = pkgs.formats.yaml { };
  go-away-module = pkgs.buildGoModule {
    pname = "go-away";
    version = "unstable";
    vendorHash = "sha256-DOAJrQlh+5gfxKIBbf5rEYt+hZ0luNkX4MxtwNoLiKo=";
    src = pkgs.fetchFromGitHub {
      owner = "WeebDataHoarder";
      repo = "go-away";
      rev = "master";
      hash = "sha256-sIwshfg4PzEVG+iC2PmPlpQsXcHB68SL6Yjk8QL3X7c=";
    };
  };

  go-away-config = format-yaml.generate "config.yml" {
    bind = {
      address = "[::1]:1443";
      network = "tcp";
    };

    backends = {
      "git.nya.vodka" = {
        url = "http://[${hosts.lxc.forgejo.ip}]:5000";
      };
    };
  };

  policy-file = pkgs.writeText "policy.yml" (
    builtins.replaceStrings [ "NETWORK_PLACEHOLDER" ] [ prefixes.base.cidr ] (
      builtins.readFile ./go-away-policy.yml
    )
  );
in
{
  systemd.services.go-away = {
    description = "go-away service";
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    wantedBy = [ "multi-user.target" ];

    serviceConfig = {
      ExecStart = "${go-away-module}/bin/go-away --config ${go-away-config} --policy ${policy-file}";
      Restart = "always";
      DynamicUser = true;
      StateDirectory = "go-away";
      WorkingDirectory = "%S/go-away";
    };
  };
}
