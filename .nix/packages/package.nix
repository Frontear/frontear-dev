{
  lib,
  buildNpmPackage,
  importNpmLock,
}:
let
  srcRoot = ../../website;
  manifest = (lib.importJSON (srcRoot + /package.json));
in buildNpmPackage (finalAttrs: {
  pname = manifest.name;
  inherit (manifest) version;

  src = with lib.fileset; toSource {
    root = srcRoot;
    fileset = unions [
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

  meta = with lib; {
    description = "The landing page of https://github.com/Frontear";
    homepage = "https://github.com/Frontear/frontear-dev";

    license = licenses.agpl3Plus;
    maintainers = with maintainers; [ frontear ];
    platforms = platforms.linux;
  };
})