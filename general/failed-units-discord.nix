{
  config,
  pkgs,
  lib,
  ...
}:

let
  cfg = config.services.failedUnitsDiscord;
  package = pkgs.writeShellApplication {
    name = "failed-units-discord";
    runtimeInputs = [
      pkgs.coreutils
      pkgs.curl
      pkgs.gawk
      pkgs.jq
      pkgs.hostname-debian
      pkgs.systemd
    ];
    text = builtins.readFile ./failed-units-discord.sh;
  };
in
{
  options.services.failedUnitsDiscord = {
    enable = lib.mkEnableOption "Discord notifications for failed systemd units";

    webhookFile = lib.mkOption {
      type = lib.types.str;
      description = "Absolute path to a file containing the Discord webhook URL.";
    };

    onFailureServices = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "Systemd services whose failures trigger the notification.";
    };
  };

  config = lib.mkIf cfg.enable (lib.mkMerge [
    {
      systemd.services.notifyFailed = {
        description = "Notify Discord about failed systemd units";
        serviceConfig = {
          Type = "oneshot";
          ExecStart = "${package}/bin/failed-units-discord ${cfg.webhookFile}";
        };
      };
    }
    {
      systemd.services = lib.genAttrs cfg.onFailureServices (_serviceName: {
        onFailure = [ "notifyFailed.service" ];
      });
    }
  ]);
}
