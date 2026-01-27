let inherit (import <nixpkgs> {}) fetchFromGitHub mkShellNoCC cacert git; in

let fetchNixpkgs =
  { rev, sha256 ? "" }: import (fetchFromGitHub { owner = "NixOS"; repo = "nixpkgs"; inherit rev sha256; }) {}; in

let inherit (fetchNixpkgs {
  rev = "1cd347bf3355fce6c64ab37d3967b4a2cb4b878c"; # 25.11 2026/01/27
  sha256 = "Mjx6p96Pkefks3+aA+72lu1xVehb6mv2yTUUqmSet6Q=";
}) nodejs_24 pnpm_10; in

mkShellNoCC {
  packages = [
    cacert git nodejs_24
    (pnpm_10.override {
      nodejs = nodejs_24;
      version = "10.28.2";
      hash = "sha256-r6mbC0s9EcHa0rRy+TGK4seGc4KXSd7VJ/ifCQcUeac=";
    })
  ];
}
