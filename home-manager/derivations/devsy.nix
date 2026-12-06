{
  stdenv,
  fetchurl,
}:
stdenv.mkDerivation rec {
  pname = "devsy";
  version = "1.27.1";

  src = fetchurl {
    url = "https://github.com/devsy-org/devsy/releases/download/v${version}/devsy-linux-amd64";
    sha256 = "sha256-K+CACrabj1PGf/nmaDZLMyzUqllSo9OjbYkU3ffr1UE=";
  };

  dontUnpack = true;
  phases = ["installPhase" "postInstall"];
  installPhase = ''
    mkdir -p $out/bin
    cp ${src} $out/bin/devsy
    chmod +x $out/bin/devsy
  '';
  postInstall = ''
    # HOME is needed for devsy to build
    export HOME=$(mktemp -d)
    mkdir -p $out/share/fish/vendor_completions.d
    $out/bin/devsy completion fish > $out/share/fish/vendor_completions.d/devsy.fish
  '';
}
