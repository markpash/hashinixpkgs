{ lib, buildGoModule, fetchFromGitHub, version , sha256 , vendorHash, extraTags ? [ ] }:

buildGoModule rec {
  pname = "nomad";
  inherit version;

  src = fetchFromGitHub {
    owner = "hashicorp";
    repo = pname;
    rev = "v${version}";
    inherit sha256;
  };
  inherit vendorHash;

  subPackages = [ "." ];

  ldflags = [
    "-s"
    "-w"
    "-X github.com/hashicorp/nomad/version.GitCommit=${version}"
  ];

  tags = [ "ui" "release" ] ++ extraTags;

  doCheck = false;

  meta = {
    homepage = "https://github.com/hashicorp/nomad";
    license = lib.licenses.mpl20;
  };
}
