{pkgs, ...}: {
  users.users.oxod = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [
      "gamemode"
      "i2c"
      "input"
      "libvirtd"
      "networkmanager"
      "plugdev"
      "uinput"
      "video"
      "docker"
      "wheel"
    ];
  };
}
