{ pkgs ? import <nixpkgs> {} }:
let
  maven39 = pkgs.maven.overrideAttrs (oldAttrs: rec {
    version = "3.9.10";
    src = pkgs.fetchurl {
      url = "https://archive.apache.org/dist/maven/maven-3/${version}/binaries/apache-maven-${version}-bin.tar.gz";
      sha256 = "sha256-4DYFmwrGPNzJNK//qhJcm/P0pM0tK5mV4a7pIZCgl5w=";
    };
  });
in
(pkgs.buildFHSEnv {
    name = "maven-env";
    targetPkgs = pkgs: (with pkgs; [
        maven39
        zsh
    ]);
    runScript = "zsh";
}).env
