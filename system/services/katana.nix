{ pkgs, ... }: {
  # uaccess can leave /dev/uinput looking like mode 0660 while the owning
  # group ACL is still empty. Restore group access without removing seat ACLs.
  services.udev.extraRules = ''
    SUBSYSTEM=="misc", KERNEL=="uinput", RUN+="${pkgs.acl}/bin/setfacl -m g::rw /dev/uinput"
  '';

  services.kanata = {
    enable = true;
    keyboards.default.config = ''
      (defsrc
        esc  f1   f2   f3   f4   f5   f6   f7   f8   f9   f10  f11  f12  prnt  slck pause
        grv  1    2    3    4    5    6    7    8    9    0    -    =    bspc  ins  home pgup    nlck kp/ kp* kp-
        tab  q    w    e    r    t    y    u    i    o    p    [    ]    \     del  end  pgdn    kp7  kp8 kp9 kp+
        caps a    s    d    f    g    h    j    k    l    ;    '    ret                          kp4  kp5 kp6
        lsft z    x    c    v    b    n    m    ,    .    /    rsft                   up         kp1  kp2 kp3 kprt
        lctl lmet lalt           spc            ralt rmet menu rctl            left down rght    kp0      kp.
      )

      (deflayer default
        esc  f1   f2   f3   f4   f5   f6   f7   f8   f9   f10  f11  f12  prnt  slck pause
        grv  1    2    3    4    5    6    7    8    9    0    -    =    bspc  ins  home pgup    nlck kp/ kp* kp-
        tab  q    w    e    r    t    y    u    i    o    p    [    ]    \     del  end  pgdn    kp7  kp8 kp9 kp+
        @cec a    s    d    f    g    h    j    k    l    ;    '    ret                          kp4  kp5 kp6
        lsft z    x    c    v    b    n    m    ,    .    /    rsft                   up         kp1  kp2 kp3 kprt
        lctl lmet lalt           spc            ralt rmet menu rctl            left down rght    kp0      kp.
      )

      (defalias
        cec (tap-hold 200 200 esc lctl)
      )
    '';
  };
}
