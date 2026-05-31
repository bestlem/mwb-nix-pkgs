{
  inputs,
  system,
  ...
}:
{

  pre-commit-check = inputs.git-hooks.lib.${system}.run {
    src = ./.;
    default_stages = [ "pre-commit" ];
    hooks = {
      # ========== General ==========

      check-case-conflicts.enable = true;
      check-executables-have-shebangs.enable = true;
      check-shebang-scripts-are-executable.enable = false;
      check-merge-conflicts.enable = true;
      detect-private-keys.enable = true;
      fix-byte-order-marker.enable = true;
      mixed-line-endings.enable = true;
      trim-trailing-whitespace.enable = true;

      forbid-submodules = {
        enable = true;
        name = "forbid submodules";
        description = "forbids any submodules in the repository";
        language = "fail";
        entry = "submodules are not allowed in this repository:";
        types = [ "directory" ];
      };

      # ========== nix ==========
      commitizen.enable = true;
      # editorconfig-checker.enable = true;
      eclint.enable = true; # github is archived but there are two eclints
      nixfmt.enable = true;
      statix.enable = true;
      deadnix = {
        enable = true;
        # settings = {
        #   noLambdaArg = true;
        # };
      };

      # ========== shellscripts ==========
      shfmt.enable = true;
      shellcheck.enable = true;

      end-of-file-fixer.enable = true;
    };
  };
}
