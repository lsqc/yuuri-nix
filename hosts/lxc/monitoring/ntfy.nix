{
  config,
  hostConfig,
  pkgs,
  ...
}:

{

  services.ntfy-sh = {
    enable = true;
    package = pkgs.ntfy-sh;
    environmentFile = config.age.secrets.ntfy-env-file.path;
    settings = {
      base-url = "https://ntfy.yuuri.nya.vodka";
      listen-http = "[${hostConfig.ip}]:5005";
      behind-proxy = true;
      require-login = true;
      enable-login = true;
      auth-default-access = "deny-all";
    };
  };

  age.secrets.ntfy-env-file = {
    file = ../../../secrets/ntfy-env-file.age;
  };
}
