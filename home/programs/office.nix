{
  lib,
  pkgs,
  config,
  ...
}: {
  home.packages = with pkgs; [
    libreoffice
    obsidian
    xournalpp
  ];

  programs.zathura = {
    enable = true;
    options = {
      recolor-lightcolor = "rgba(0,0,0,0)";
      default-bg = "rgba(0,0,0,0.7)";

      font = "Inter 12";
      selection-notification = true;

      selection-clipboard = "clipboard";
      adjust-open = "best-fit";
      pages-per-row = "1";
      scroll-page-aware = "true";
      scroll-full-overlap = "0.01";
      scroll-step = "100";
      zoom-min = "10";
    };
    extraConfig = "include theme";
  };

  xdg.configFile = {
    "zathura/onedark".text = ''
      set notification-error-bg "#282c34"
      set notification-error-fg "#e06c75"
      set notification-warning-bg "#282c34"
      set notification-warning-fg "#e5c07b"
      set notification-bg "#282c34"
      set notification-fg "#abb2bf"
      set completion-bg "#21252b"
      set completion-fg "#abb2bf"
      set completion-group-bg "#21252b"
      set completion-group-fg "#61afef"
      set completion-highlight-bg "#61afef"
      set completion-highlight-fg "#282c34"
      set index-bg "#282c34"
      set index-fg "#abb2bf"
      set index-active-bg "#61afef"
      set index-active-fg "#282c34"
      set inputbar-bg "#282c34"
      set inputbar-fg "#abb2bf"
      set statusbar-bg "#21252b"
      set statusbar-fg "#abb2bf"
      set highlight-color "rgba(229,192,123,0.5)"
      set highlight-active-color "rgba(97,175,239,0.5)"
      set default-bg "#282c34"
      set default-fg "#abb2bf"
      set render-loading-bg "#282c34"
      set render-loading-fg "#abb2bf"
      set recolor-lightcolor "#282c34"
      set recolor-darkcolor "#abb2bf"
      set recolor "true"
      set recolor-keephue "true"
    '';
    "zathura/onelight".text = ''
      set notification-error-bg "#fafafa"
      set notification-error-fg "#e45649"
      set notification-warning-bg "#fafafa"
      set notification-warning-fg "#c18401"
      set notification-bg "#fafafa"
      set notification-fg "#383a42"
      set completion-bg "#eaeaeb"
      set completion-fg "#383a42"
      set completion-group-bg "#eaeaeb"
      set completion-group-fg "#4078f2"
      set completion-highlight-bg "#4078f2"
      set completion-highlight-fg "#fafafa"
      set index-bg "#fafafa"
      set index-fg "#383a42"
      set index-active-bg "#4078f2"
      set index-active-fg "#fafafa"
      set inputbar-bg "#fafafa"
      set inputbar-fg "#383a42"
      set statusbar-bg "#eaeaeb"
      set statusbar-fg "#383a42"
      set highlight-color "rgba(193,132,1,0.5)"
      set highlight-active-color "rgba(64,120,242,0.5)"
      set default-bg "#fafafa"
      set default-fg "#383a42"
      set render-loading-bg "#fafafa"
      set render-loading-fg "#383a42"
      set recolor-lightcolor "#fafafa"
      set recolor-darkcolor "#383a42"
      set recolor "true"
      set recolor-keephue "true"
    '';
  };

  home.activation.zathuraTheme = lib.hm.dag.entryAfter ["writeBoundary"] ''
    tgt="${config.xdg.configHome}/zathura/theme"
    [ -e "$tgt" ] || run ln -sf onedark "$tgt"
  '';

  services.darkman.scripts.zathura = ''
    if [ "$1" = "light" ]; then variant=onelight; else variant=onedark; fi
    ln -sf "$variant" "${config.xdg.configHome}/zathura/theme"
  '';
}
