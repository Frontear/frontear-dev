{
  lib,
  buildNpmPackage,
  importNpmLock,

  lastModified ? throw "set `lastModified` to an epoch string",
}:
let
  srcRoot = ../../../website;
  manifest = (lib.importJSON (srcRoot + /package.json));
in buildNpmPackage (finalAttrs: {
  pname = manifest.name;
  inherit (manifest) version;

  src = with lib.fileset; toSource {
    root = srcRoot;
    fileset = unions [
      (srcRoot + /content)
      (srcRoot + /public)
      (srcRoot + /src)
      (srcRoot + /astro.config.mjs)
      (srcRoot + /package-lock.json)
      (srcRoot + /package.json)
      (srcRoot + /tsconfig.json)
    ];
  };

  npmDeps = importNpmLock { npmRoot = srcRoot; };
  inherit (importNpmLock) npmConfigHook;

  # SOURCE_DATE_EPOCH normally checks the `mtime` of source files and picks the
  # latest one, but in our case `src` is a derivation that copies the files
  # into the store, which drops their `mtime` values.
  #
  # The `lastModified` value comes from the flake itself.
  env = {
    SOURCE_DATE_EPOCH = toString lastModified;
  };

  # Consumed by the `devShell`.
  passthru = {
    inherit (finalAttrs)
      env
      ;
  };

  meta = with lib; {
    description = "The source code for my personal website";
    homepage = "https://github.com/Frontear/frontear-dev";

    license = licenses.agpl3Plus;
    maintainers = with maintainers; [ frontear ];
    platforms = platforms.linux;
  };
})