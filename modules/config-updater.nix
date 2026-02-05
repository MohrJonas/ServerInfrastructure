{ lib, config, comin, ... }:
let cfg = config.services.config-updater;
in
{
  imports = [
    comin.nixosModules.comin
  ];

  options.services.config-updater = {
      enable = lib.mkEnableOption "Whether to enable this module";
      repo = {
        url = lib.mkOption {
          type = lib.types.str;
          description = "URL to the git repo to update from";
        };
        branch = lib.mkOption {
          type = lib.types.str;
          description = "Name of the main branch";
        };
      };
    };

  config = lib.mkIf cfg.enable {
    services.comin = {
      enable = true;
      remotes = [
        {
          name = "origin";
          url = cfg.repo.url;
          branches.main.name = cfg.repo.branch;
        }
      ];
    };
  };
}
