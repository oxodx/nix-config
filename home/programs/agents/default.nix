{pkgs, ...}: {
  imports = [./skills];

  home.packages = with pkgs; [
    codex
    ctx7
  ];

  home.file = {
    ".codex/AGENTS.md".source = ./rules.md;
    ".pi/agent/AGENTS.md".source = ./rules.md;
    ".agents/AGENTS.md".source = ./rules.md;
  };
  xdg.configFile."opencode/AGENTS.md".source = ./rules.md;
}
