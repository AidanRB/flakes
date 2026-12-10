{ pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    /etc/nixos/hardware-configuration.nix
    ./UEFI.nix
  ];

  fileSystems = {
    "/".options = [ "compress=zstd" ];
    "/home".options = [ "compress=zstd" ];
    "/nix".options = [
      "compress=zstd"
      "noatime"
    ];
  };
  swapDevices = [ { device = "/swap/swapfile"; } ];

  hardware.amdgpu.opencl.enable = true;

  boot = {
    # hibernation
    kernelParams = [ "resume_offset=13116672" ];
    kernelPackages = pkgs.linuxPackages_latest;
    resumeDevice = "/dev/disk/by-label/nixos";
    initrd = {
      availableKernelModules = [ "btrfs" ];
      supportedFilesystems.btrfs = true;
    };
  };

  # hibernate after 30m asleep in suspend-then-hibernate
  systemd.sleep.settings.Sleep.HibernateDelaySec = "30m";

  networking = {
    hostName = "blackbox";

    interfaces.enp8s0.wakeOnLan.enable = true;

    firewall = {
      # 4567 general
      # 7777 terraria
      # 25565/8123 minecraft/dynmap
      allowedTCPPorts = [
        4567
        7777
        25565
        8123
      ];
      allowedUDPPorts = [
        4567
        7777
        25565
        8123
      ];
    };
  };

  users.users.aidan.packages = with pkgs; [
    # games
    kdePackages.granatier

    # multimedia
    spotify
    kdePackages.kdenlive
    mediainfo
    obs-studio

    # web
    google-chrome
    thunderbird

    # tools
    menulibre
    qFlipper
    gcolor3
    dotnet-sdk_10
    cloudflared

    # astra monitor
    pciutils
    amdgpu_top
    easyeffects
    piper
  ];

  programs = {
    firefox.enable = true;
  };

  services = {
    printing = {
      enable = true;
      drivers = [ pkgs.brlaser ];
    };

    ollama = {
      enable = true;
      # loadModels = [
      #   "deepseek-r1:8b"
      #   "qwen2.5-coder:1.5b"
      # ];
    };

    tailscale.enable = true;
    openssh.enable = true;
    cloudflared.enable = true;

    # hardware support
    ratbagd.enable = true;

    pipewire = {
      alsa.enable = true;
    };

    # disable suspending after wakeOnLan while sitting on the login screen
    displayManager.gdm.autoSuspend = false;

    flatpak.enable = true;
  };

  system.stateVersion = "23.11";
}
