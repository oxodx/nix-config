hl.layer_rule({
  match = { namespace = "^(quickshell:notifications:overlay|quickshell:osd|vicinae|logout_dialog|quickshell:sidebar|quickshell:popup)$" },
  blur = true,
})
hl.layer_rule({
  match = { namespace = "^(quickshell:osd)$" },
  ignore_alpha = 0.2,
})
hl.layer_rule({
  match = { namespace = "^(vicinae|logout_dialog|quickshell:popup)$" },
  ignore_alpha = 0.5,
})
hl.layer_rule({
  match = { namespace = "^(quickshell:sidebar|quickshell:notifications:overlay)$" },
  ignore_alpha = 0.4,
})
hl.layer_rule({
  match = { namespace = "^quickshell.*$" },
  blur_popups = true,
})
hl.layer_rule({
  match = { namespace = "^(quickshell:bar)$" },
  ignore_alpha = 0.1,
})
hl.layer_rule({
  match = { namespace = "^(quickshell:notifications:overlay|quickshell:sidebar|quickshell:popup)$" },
  no_anim = true,
})

hl.window_rule({ match = { title = "^(Media viewer)$" }, float = true })
hl.window_rule({ match = { class = "chrome-nngceckbapebfimnlniiiahkandclblb-Default" }, float = true })
hl.window_rule({ match = { title = "^(.*Bitwarden Password Manager.*)$" }, float = true })
hl.window_rule({ match = { class = "^(org.gnome.Calculator)$" }, float = true })
hl.window_rule({ match = { class = "^(org.gnome.Calculator)$" }, size = "360 490" })
hl.window_rule({ match = { class = "^(osu!|cs2)$" }, immediate = true })
hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, float = true })
hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, pin = true })
hl.window_rule({ match = { title = "^(Firefox — Sharing Indicator)$" }, workspace = "special silent" })
hl.window_rule({ match = { title = "^(Zen — Sharing Indicator)$" }, workspace = "special silent" })
hl.window_rule({ match = { title = "^(.*is sharing (your screen|a window).)$" }, workspace = "special silent" })
hl.window_rule({ match = { title = "^(Spotify( Premium)?)$" }, workspace = "9 silent" })
hl.window_rule({ match = { title = "^(YouTube Music)$" }, workspace = "9 silent" })
hl.window_rule({ match = { class = "^(mpv|.+exe|celluloid)$" }, idle_inhibit = "focus" })
hl.window_rule({ match = { class = "^(zen)$", title = "^(.*YouTube.*)$" }, idle_inhibit = "focus" })
hl.window_rule({ match = { class = "^(zen)$" }, idle_inhibit = "fullscreen" })
hl.window_rule({ match = { class = "^(gcr-prompter)$" }, dim_around = true })
hl.window_rule({ match = { class = "^(xdg-desktop-portal-gtk)$" }, dim_around = true })
hl.window_rule({ match = { class = "^(polkit-gnome-authentication-agent-1)$" }, dim_around = true })
hl.window_rule({ match = { class = "^(zen)$", title = "^(File Upload)$" }, dim_around = true })
hl.window_rule({ match = { xwayland = true }, rounding = 0 })
hl.window_rule({ match = { class = "^(.*jetbrains.*)$", title = "^(Confirm Exit|Open Project|win424|win201|splash)$" }, center = true })
hl.window_rule({ match = { class = "^(.*jetbrains.*)$", title = "^(splash)$" }, size = "640 400" })
hl.window_rule({ match = { class = "^(zen|firefox|chromium-browser|chrome-.*)$" }, scroll_touchpad = 0.1 })
hl.window_rule({ match = { class = "^(obsidian)$" }, scroll_touchpad = 0.1 })
hl.window_rule({ match = { class = "^(steam)$" }, scroll_touchpad = 0.1 })
hl.window_rule({ match = { class = "^(Zotero)$" }, scroll_touchpad = 0.1 })
hl.window_rule({ match = { class = "^(com.github.xournalpp.xournalpp)$" }, scroll_touchpad = 0.1 })
hl.window_rule({ match = { class = "^(libreoffice.*)$" }, scroll_touchpad = 0.1 })
hl.window_rule({ match = { class = "^(.virt-manager-wrapped)$" }, scroll_touchpad = 0.1 })
hl.window_rule({ match = { class = "^(xdg-desktop-portal-gtk)$" }, scroll_touchpad = 0.1 })
hl.window_rule({ match = { class = "^(org.prismlauncher.PrismLauncher)$" }, scroll_touchpad = 0.1 })
hl.window_rule({ match = { class = "^(org.kde.kdeconnect.app)$" }, scroll_touchpad = 0.1 })
hl.window_rule({ match = { class = "^(org.pwmt.zathura)$" }, scroll_touchpad = 0.1 })
hl.window_rule({ match = { class = "MATLAB" }, scroll_touchpad = 0.1 })
