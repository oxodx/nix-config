{pkgs, ...}: {
  environment.systemPackages = [
    pkgs.cmake
    (pkgs.cmake-language-server.override {
      # The formatter wheel declares its distribution as cmakelang.
      cmake-format = pkgs.cmake-format.overrideAttrs {pname = "cmakelang";};
    })
  ];
}
