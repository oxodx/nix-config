{pkgs, ...}: {
  imports = [./skills];

  home.packages = with pkgs; [
    codex
    opencode
    pi-coding-agent
    ctx7
  ];

  home.file = {
    ".codex/AGENTS.md".source = ./rules.md;
    ".pi/agent/AGENTS.md".source = ./rules.md;
    ".agents/AGENTS.md".source = ./rules.md;
  };
  xdg.configFile."opencode/AGENTS.md".source = ./rules.md;

  home.sessionVariables = {
    PI_TELEMETRY = "0";
    PI_SKIP_VERSION_CHECK = "1";
    OPENCODE_DISABLE_AUTOUPDATE = "1";
  };

  home.sessionVariablesExtra = ''
    export OPENCODE_CONFIG_CONTENT='{"share":"disabled"}'
  '';
}
