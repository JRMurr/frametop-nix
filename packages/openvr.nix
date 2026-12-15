# The OpenVR SDK upstream pins (scripts/openvr.sh), whatever nixpkgs ships: a consumer's
# nixpkgs.follows otherwise picks the header version (2.18 renamed events vr.cpp uses).
{ openvr, fetchFromGitHub }:

openvr.overrideAttrs (
  finalAttrs: _: {
    version = "2.15.6";
    src = fetchFromGitHub {
      owner = "ValveSoftware";
      repo = "openvr";
      rev = "v${finalAttrs.version}";
      hash = "sha256-xtCqro73fWQ6i0PiVmWYCK30DUSq1WeALoUolUjuWlE=";
    };
  }
)
