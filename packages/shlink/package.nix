{
  fetchFromGitHub,
  php,
  bash,
}:

php.buildComposerProject2 (final: {
  pname = "shlink";
  version = "v5.0.0";

  src = fetchFromGitHub {
    owner = "shlinkio";
    repo = "shlink";
    rev = "v5.0.0";
    hash = "sha256-GOexTdz1RDdnRgcFYXn5JVwTZWQdycMlm1CLC88sirU=/sa63bJVuQ3+cGBAY=";
  };

  nativeBuildInputs = [
    bash
  ];

  composerLock = ./composer.lock;
  composerStrictValidation = false;

  vendorHash = "sha256-nkp3TlIPIC6rs7HGSuw0A4gj/MKb4Tb61JdjnrUND+U=";
})
