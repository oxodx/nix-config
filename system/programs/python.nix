{pkgs, ...}: {
  environment.systemPackages = [
    (pkgs.python313.withPackages (ps:
      with ps; [
        ty
        ruff
        jupyter
        ipython
        pandas
        numpy
        requests
        pyquery
        pyyaml
        toml
        protobuf
      ]))
  ];
}
