{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (config.users.users.oxod) home;
  browser = ["firefox"];
  imageViewer = ["org.gnome.Loupe"];
  videoPlayer = ["io.github.celluloid_player.Celluloid"];
  audioPlayer = ["io.bassi.Amberol"];

  xdgAssociations = type: program: list:
    builtins.listToAttrs (
      map (e: {
        name = "${type}/${e}";
        value = program;
      })
      list
    );

  image = xdgAssociations "image" imageViewer [
    "png"
    "svg"
    "jpeg"
    "gif"
  ];
  video = xdgAssociations "video" videoPlayer [
    "mp4"
    "avi"
    "mkv"
  ];
  audio = xdgAssociations "audio" audioPlayer [
    "mp3"
    "flac"
    "wav"
    "aac"
  ];
  browserTypes =
    (xdgAssociations "application" browser [
      "json"
      "x-extension-htm"
      "x-extension-html"
      "x-extension-shtml"
      "x-extension-xht"
      "x-extension-xhtml"
      "xhtml+xml"
    ])
    // (xdgAssociations "x-scheme-handler" browser [
      "about"
      "chrome"
      "ftp"
      "http"
      "https"
      "unknown"
    ]);

  associations = builtins.mapAttrs (_: v: (map (e: "${e}.desktop") v)) (
    {
      "application/pdf" = ["org.pwmt.zathura-pdf-mupdf"];
      "text/html" = browser;
      "text/plain" = ["neovim"];
      "inode/directory" = ["yazi"];
      "x-scheme-handler/tg" = ["org.telegram.desktop"];
      "x-scheme-handler/tonsite" = ["org.telegram.desktop"];
    }
    // image
    // video
    // audio
    // browserTypes
  );
  mimeApps = pkgs.writeText "mimeapps.list" (lib.generators.toINI {} {
    "Default Applications" = builtins.mapAttrs (_: apps: lib.concatStringsSep ";" apps + ";") associations;
  });
  dirs = {
    DESKTOP = "Desktop";
    DOCUMENTS = "Documents";
    DOWNLOAD = "Downloads";
    MUSIC = "Music";
    PICTURES = "Pictures";
    PROJECTS = "Projects";
    PUBLICSHARE = "Public";
    SCREENSHOTS = "Pictures/Screenshots";
    TEMPLATES = "Templates";
    VIDEOS = "Videos";
  };
  userDirs = lib.mapAttrs' (name: path: lib.nameValuePair "XDG_${name}_DIR" "${home}/${path}") dirs;
in {
  environment.systemPackages = [pkgs.xdg-user-dirs pkgs.shared-mime-info];
  environment.sessionVariables =
    userDirs
    // {
      XDG_BIN_HOME = "${home}/.local/bin";
      LESSHISTFILE = "${config.xdg.cacheHome}/less/history";
      LESSKEY = "${config.xdg.configHome}/less/lesskey";
      WINEPREFIX = "${config.xdg.dataHome}/wine";
      XAUTHORITY = "\${XDG_RUNTIME_DIR}/Xauthority";
      LOCALE_ARCHIVE_2_27 = "${pkgs.glibcLocales}/lib/locale/locale-archive";
      EDITOR = "nvim";
      DIRENV_LOG_FORMAT = "";
      NIX_AUTO_RUN = "1";
      MANPAGER = "sh -c 'col -bx | bat -l man -p'";
      MANROFFOPT = "-c";
      QT_QPA_PLATFORM = "wayland;x11";
      XDG_SESSION_TYPE = "wayland";
    };
  home.directories = builtins.attrValues dirs ++ map (lib.removePrefix "${home}/") [config.xdg.cacheHome config.xdg.stateHome];
  xdg.configFile = {
    "mimeapps.list".source = mimeApps;
    "user-dirs.conf".text = "enabled=False";
    "user-dirs.dirs".text = lib.concatStrings (lib.mapAttrsToList (key: value: ''${key}="${value}"'' + "\n") userDirs);
  };
  xdg.dataFile = {
    "applications/mimeapps.list".source = mimeApps;
    "applications/yazi.desktop".text = ''
      [Desktop Entry]
      Name=Yazi
      NoDisplay=true
      Type=Application
    '';
  };
}
