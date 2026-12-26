{pkgs, ...}: {
  users.users.oxod = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [
      "gamemode"
      "i2c"
      "input"
      "libvirtd"
      "networkmanager"
      "plugdev"
      "transmission"
      "uinput"
      "video"
      "docker"
      "wheel"
    ];
  };
}
