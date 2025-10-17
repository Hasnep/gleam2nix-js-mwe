{
  lib,
  newScope,
  beamPackages,
  buildGleam,
  fetchgit,
}:

let
  inherit (beamPackages) buildMix buildRebar3 fetchHex;
in

lib.makeScope newScope (self: {
  gleam_stdlib = buildGleam {
    name = "gleam_stdlib";
    version = "0.65.0";
    otpApplication = "gleam_stdlib";

    src = fetchHex {
      pkg = "gleam_stdlib";
      version = "0.65.0";
      sha256 = "sha256-fGnHHYxJOuEaUYSCincRDrBad4br+LJbNqcvh5w+4Qc=";
    };
  };
})
