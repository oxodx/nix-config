{
  imports = [
    ./gnome.nix
    ./greetd.nix
    ./katana.nix
    ./location.nix
    ./pipewire.nix
    ./power.nix
  ];

  hardware.brillo.enable = true;

  services = {
    dbus.implementation = "broker";

    psd = {
      enable = true;
      resyncTimer = "10min";
    };
  };
}
