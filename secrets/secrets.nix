let
  keys = import ../keys.nix;
in
{
  "forgejo-oidc-client-secret.age" = {
    publicKeys = keys.userKeys.regular.lsqc ++ keys.hostKeys.forgejo ++ keys.hostKeys.kanidm;
  };

  "kanidm-idm-admin-password.age" = {
    publicKeys = keys.userKeys.regular.lsqc ++ keys.hostKeys.kanidm;
  };

  "kanidm-admin-password.age" = {
    publicKeys = keys.userKeys.regular.lsqc ++ keys.hostKeys.kanidm;
  };

  "grafana-oidc-client-secret.age" = {
    publicKeys = keys.userKeys.regular.lsqc ++ keys.hostKeys.monitoring ++ keys.hostKeys.kanidm;
  };

  "grafana-secret-key.age" = {
    publicKeys = keys.userKeys.regular.lsqc ++ keys.hostKeys.monitoring;
  };

  "forgejo-runner-token.age" = {
    publicKeys = keys.userKeys.regular.lsqc ++ keys.hostKeys.forgejo-runner;
  };

  "ntfy-env-file.age" = {
    publicKeys = keys.userKeys.regular.lsqc ++ keys.hostKeys.monitoring;
  };

  "prometheus-alertmanager-ntfy.age" = {
    publicKeys = keys.userKeys.regular.lsqc ++ keys.hostKeys.monitoring;
  };
}
