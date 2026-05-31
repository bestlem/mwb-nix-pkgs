_lib: pkgs:

{
  racket-minimal = pkgs.callPackage ../by-name/ra/racket/minimal.nix {
    stdenv = pkgs.stdenvAdapters.makeStaticLibraries pkgs.stdenv;
  };
}
