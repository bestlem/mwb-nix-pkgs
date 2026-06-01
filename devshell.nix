{
  pkgs ? import <nixpkgs> { },
  checks,
}:

{
  default = pkgs.mkShellNoCC {
    NIX_CONFIG = "extra-experimental-features = nix-command flakes";

    inherit (checks.pre-commit-check) shellHook;
    buildInputs = checks.pre-commit-check.enabledPackages;

    nativeBuildInputs = builtins.attrValues {
      inherit (pkgs)
        nix
        nix-update
        git
        just
        pre-commit

        ;
    };
  };
}
