{
  config,
  lib,
  inputs,
  ...
}: let
  inherit (inputs) mattpocock-skills i-have-adhd humanizer ponytail;
  local = ./.;
  checkout = "${config.home.homeDirectory}/dev/nix-config/home/programs/agents/skills";
  localNames = lib.attrNames (
    lib.filterAttrs (name: type: type == "directory") (builtins.readDir local)
  );

  upstream = let
    mp = "${mattpocock-skills}/skills";
  in {
    diagnosing-bugs = "${mp}/engineering/diagnosing-bugs";
    domain-modeling = "${mp}/engineering/domain-modeling";
    grill-with-docs = "${mp}/engineering/grill-with-docs";
    grilling = "${mp}/productivity/grilling";
    prototype = "${mp}/engineering/prototype";
    research = "${mp}/engineering/research";
    retro = "${mp}/engineering/retro";
    setup-matt-pocock-skills = "${mp}/engineering/setup-matt-pocock-skills";
    wayfinder = "${mp}/engineering/wayfinder";
    writing-for-agents = "${mp}/productivity/writing-for-agents";
    i-have-adhd = "${i-have-adhd}/skills/i-have-adhd";
    ponytail-review = "${ponytail}/skills/ponytail-review";
  };

  humanizerFiles = {
    ".agents/skills/humanizer/SKILL.md".source = "${humanizer}/SKILL.md";
    ".agents/skills/humanizer/agents".source = "${humanizer}/agents";
  };
in {
  assertions = [
    {
      assertion = lib.all (name: !(upstream ? ${name}) && name != "humanizer") localNames;
      message = "agents/skills and the upstream skill set define the same skill name";
    }
  ];

  home.file =
    lib.listToAttrs (
      map (
        name:
          lib.nameValuePair ".agents/skills/${name}" {
            source = config.lib.file.mkOutOfStoreSymlink "${checkout}/${name}";
          }
      )
      localNames
    )
    // lib.mapAttrs' (
      name: path: lib.nameValuePair ".agents/skills/${name}" {source = path;}
    )
    upstream
    // humanizerFiles;
}
