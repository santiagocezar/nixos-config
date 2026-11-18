{
  stdenv,
  fetchurl,
  autoPatchelfHook,
  makeWrapper,
  wrapGAppsHook3,
  gtk3,
  libGLU,
  libxxf86vm,
  libxtst,
}:

stdenv.mkDerivation (finalAttrs: {
  version = "20250314";
  pname = "pseint";

  src = fetchurl {
    # url = "http://prdownloads.sourceforge.net/pseint/pseint-l64-${finalAttrs.version}.tgz?download";
    url = "https://sitsa.dl.sourceforge.net/project/pseint/${finalAttrs.version}/pseint-l64-${finalAttrs.version}.tgz";
    sha256 = "sha256-hxMSY02o4aDkWwutvcuKDmfb5R5L+M9f4/83/ZgXGRs=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    makeWrapper
    wrapGAppsHook3
  ];

  buildInputs = [
    gtk3
    libGLU
    libxxf86vm
    libxtst
  ];

  installPhase = ''
    runHook preInstall
    install -m755 -D bin/* -t $out/bin/
    install -m755 -D lib/* -t $out/lib/

    cp -r ejemplos help imgs perfiles pseint.dir Inconsolata-Regular.ttf version $out/
    runHook postInstall
  '';

  postFixup = ''
    wrapProgram $out/bin/wxPSeInt \
        --chdir $out
  '';
})
