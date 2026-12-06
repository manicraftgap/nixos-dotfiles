{ lib, rustPlatform, fetchFromGitHub, pkg-config, wayland, patchelf }:

rustPlatform.buildRustPackage {
  pname = "cursor-trail";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "sopha-cc";
    repo = "cursor-trail";
    rev = "344c73752f70baa1b98c25e98db411debe1afaa2";
    hash = "sha256-F5Uy+lTD8n/gNfPRCuC19w3j1vqUNe9mKQprMkHLnIc=";
  };

  cargoHash = "sha256-AejyCqL63A0bR1BvX5JFWPBC0JRHfevilni5jZyl+sc=";

  nativeBuildInputs = [ pkg-config patchelf ];
  buildInputs = [ wayland ];
  postFixup = ''
    patchelf --add-rpath ${lib.makeLibraryPath [ wayland ]} $out/bin/cursor-trail
  '';

  meta = {
    description = "Cursor trail overlay for Wayland";
    homepage = "https://github.com/sopha-cc/cursor-trail";
    mainProgram = "cursor-trail";
  };
}
