{
  self,
  ...
}:
{
  perSystem = { self', pkgs, ... }: {
    packages = {
      default = self'.packages.website;

      website = pkgs.callPackage ./website/package.nix {
        inherit (self) lastModified;
      };
    };
  };
}