{
  lib,
  config,
  opts,
  hostConfig,
  ...
}:

{

  systemd.services.forgejo = {
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
  };

  services = {
    forgejo = {
      enable = true;

      settings = {
        ui = {
          DEFAULT_THEME = "custom";
          THEMES = "forgejo-auto,forgejo-light,forgejo-dark,custom";
        };
        service = {

          DISABLE_REGISTRATION = false;
          ALLOW_ONLY_EXTERNAL_REGISTRATION = true;
          ENABLE_INTERNAL_SIGNIN = false;
          SHOW_REGISTRATION_BUTTON = false;
        };

        oauth2_client = {
          ENABLE_AUTO_REGISTRATION = true;
          USERNAME = "preferred_username";
          ACCOUNT_LINKING = "auto";
        };

        server = rec {

          HTTP_ADDR = hostConfig.ip;
          DOMAIN = opts.forgejo.domain;
          ROOT_URL = "https://${DOMAIN}";
          HTTP_PORT = 5000;

          # START_SSH_SERVER = true;
          # SSH_DOMAIN = "ssh." + opts.forgejo.domain;
          # SSH_LISTEN_HOST = hostConfig.ip;
          # SSH_PORT = lib.lists.head config.services.openssh.ports;
        };
      };
    };
  };

  systemd.tmpfiles.rules = [
    "d '${config.services.forgejo.customDir}/templates' - forgejo forgejo - -"
    "d '${config.services.forgejo.customDir}/public' - forgejo forgejo - -"
    "d '${config.services.forgejo.customDir}/public/assets' - forgejo forgejo - -"
    "d '${config.services.forgejo.customDir}/public/assets/css' - forgejo forgejo - -"
    "C+ '${config.services.forgejo.customDir}/public/assets/css/theme-custom.css' - forgejo forgejo - ${./theme-custom.css}"
    # "C+ '${config.services.forgejo.customDir}/templates/home.tmpl' - forgejo forgejo - ${./home.tmpl}"
  ];

}
