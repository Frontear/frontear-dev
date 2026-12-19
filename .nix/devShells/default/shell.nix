{
  lib,
  mkShell,
  inputsFrom,
}:
mkShell {
  inherit inputsFrom;

  packages = [
  ];

  env = lib.pipe inputsFrom [
    (lib.map (x: x.env or {}))
    lib.mergeAttrsList
  ];
}