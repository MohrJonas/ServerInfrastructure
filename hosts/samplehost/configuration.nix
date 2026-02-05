{ ... }:
{
  services.config-updater = {
    enable = true;
    repo = {
      url = "https://github.com/MohrJonas/ServerInfrastructure";
      branch = "main";
    };
  };
}
