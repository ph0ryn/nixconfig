{
  pkgs,
  user,
  ...
}:
{
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  system.stateVersion = "26.05";

  nixpkgs = {
    hostPlatform = "x86_64-linux";
    config.allowUnfree = true;
  };

  networking = {
    hostName = "NixPavilion";
    networkmanager.enable = true;
  };

  time.timeZone = "Asia/Tokyo";

  hardware.bluetooth.enable = true;
  security.rtkit.enable = true;

  programs = {
    nh = {
      enable = true;
      clean = {
        enable = true;
        dates = "weekly";
        extraArgs = "--keep-since 7d --keep-one";
      };
    };
    zsh = {
      enable = true;
      enableCompletion = false;
    };
  };

  users.users.${user} = {
    isNormalUser = true;
    description = "ph0ryn";
    shell = pkgs.zsh;
    openssh.authorizedKeys.keys = [
      "sk-ecdsa-sha2-nistp256@openssh.com AAAAInNrLWVjZHNhLXNoYTItbmlzdHAyNTZAb3BlbnNzaC5jb20AAAAIbmlzdHAyNTYAAABBBAq+k3fZxrDgT8oKHHTcTNVkA9zlOh+yoKYd19cwEBsYEFBj4UAukzjaEPy3ee5cpuENr77rzusGA6BEtnhHp00AAAAEc3NoOg== ssh:"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIP3CNIr/Fppj4ql51Lk8R+iG1bXwWdijShpzObkDOT3h hatch"
    ];
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };

  imports = [
    ../../modules/nix.nix
    ./desktop.nix
    ./hardware-configuration.nix
    ./service.nix
    ./language.nix
  ];
}
