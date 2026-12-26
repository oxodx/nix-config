{
  self,
  lib,
  pkgs,
  config,
  ...
}: let
  firefoxSharedProfile = pkgs.symlinkJoin {
    name = "firefox-shared-profile-${pkgs.firefox.version}";
    paths = [pkgs.firefox];
    nativeBuildInputs = [pkgs.makeWrapper];
    postBuild = ''
      wrapProgram "$out/bin/firefox" --add-flags '-P default-release'
    '';
  };
in {
  imports = [
    ./hardwareConfig.nix
  ];

  boot.loader = {
    efi.canTouchEfiVariables = false;
    grub = {
      enable = true;
      efiSupport = true;
      device = "nodev";
      efiInstallAsRemovable = false;
      configurationLimit = 3;
    };
  };

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  time.timeZone = "Europe/Amsterdam";

  users.groups.oxod.gid = 1000;
  users.users.oxod = {
    isNormalUser = true;
    uid = 1000;
    group = "oxod";
    extraGroups = ["wheel" "networkmanager"];
  };

  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  services.desktopManager.plasma6.enable = true;
  services.xserver.videoDrivers = ["nvidia"];
  hardware.nvidia = {
    open = false;
    modesetting.enable = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
  hardware.enableRedistributableFirmware = true;
  hardware.bluetooth.enable = true;
  nixpkgs.config.allowUnfree = true;
  programs.steam.enable = true;
  programs.fish.enable = true;
  programs.direnv.enable = true;
  services.mullvad-vpn.enable = true;
  services.mullvad-vpn.gui.enable = true;
  environment.systemPackages = with pkgs; [
    pi-coding-agent
    codex
    firefoxSharedProfile
    chromium
    tor-browser
    ghostty
    kdePackages.konsole
    prismlauncher
    quickshell
    gamescope
    wineWow64Packages.stable
    packwiz
    git
    neovim
    vim
    nano
    lazygit
    nodejs
    rustc
    cargo
    gcc
    (lib.lowPrio clang)
    lua-language-server
    luaPackages.luacheck
    shfmt
    stylua
    nixd
    alejandra
    btop
    htop
    eza
    fastfetch
    glow
    starship
    zoxide
    wl-clipboard
    wget
    unzip
  ];
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  nix.settings.experimental-features = ["nix-command" "flakes"];
  system.stateVersion = "26.11";
}
