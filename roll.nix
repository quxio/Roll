{ stdenv, fetchFromGitHub, lib }:

stdenv.mkDerivation (finalAttrs: {
  pname = "roll";
  version = "1.0.0";
  src = fetchFromGitHub {
    owner = "quxio";
    repo = "roll";
    rev = "v${finalAttrs.version}";
    sha256 = "0ipa3i0d9pgh280mdhxasr6ng5my6jkqdypnd4plcymfknh2grb3";
  };
  makeFlags = [ "prefix=${placeholder "out"}" ];
  meta = {
    description = "A fast CLI dice roller and random sampler utility.";
    homepage = "https://github.com/quxio/Roll";
    license = lib.licenses.mit;
    mainProgram = "roll";
    platforms = lib.platforms.unix;
  };
})
