{ lib, pkgs, fetchFromGitHub }:

lib.attrsets.mapAttrs'
  (
    version: { go, sha256, vendorHash, extraTags ? [ ] }:
    lib.attrsets.nameValuePair ("nomad_" + (builtins.replaceStrings [ "." ] [ "_" ] version)) (
      (import ./nomad.nix) {
        inherit lib fetchFromGitHub version sha256 vendorHash extraTags;
        buildGoModule = pkgs.buildGoModule.override { go = pkgs.buildPackages.${go}; };
      }
    )
  )
{
  "2.1.1" = { go = "go_1_27"; sha256 = "sha256-Cv6fe8AKNuTNAJYmNI6mgxP9NvVzGizZIYbUVVm8Olw="; vendorHash = "sha256-d8PfBcwz/7Pi6nRhnKNpRkCDxqXMzw9graSa4AkB76A="; };
  "2.1.0" = { go = "go_1_27"; sha256 = "sha256-x0DP2F6Iko1q+OdwNBHeX5pGnR9/Fwe4U2kcSihFyp0="; vendorHash = "sha256-J8zt2eEdRqu/tpYvfvgPRaa/cCJfUvqf6HNEfbvk0l4="; };

  "2.0.7" = { go = "go_1_27"; sha256 = "sha256-JOcN8Xyey84R2oA1lr9f6k/aNY1AJreig3fP3IM9C1M="; vendorHash = "sha256-5/ziFzfTgjtvRWCEZoRQMA+1BeAwJwWV9R5C4jSFuPA="; };
  "2.0.6" = { go = "go_1_27"; sha256 = "sha256-2HZ+XgYgxOrE1T52QAJ2hoB4aRcmn5lxz1pEcxCyKls="; vendorHash = "sha256-kkdTqn9WaXfyH0GbQGbpkAh+msrQiqPzIG9h80A3m90="; extraTags = [ "hashicorpmetrics" ]; };
  "2.0.5" = { go = "go_1_27"; sha256 = "sha256-38FKorYBdjhGdJnuDb6nYt39A5318POmNMOLwYDirls="; vendorHash = "sha256-eptrGukLHNTsJxcSAahtft/7UTiBsx65OcWJzXJZtS8="; extraTags = [ "hashicorpmetrics" ]; };
  "2.0.4" = { go = "go_1_27"; sha256 = "sha256-IBp3Z2NWKCdh86ibuUT9AmPJeSJJO2+3RAyanDJIhmo="; vendorHash = "sha256-B2m4utfhZEdDy+McVGV0MmvTG112Qbq9OQp/4EjrzTE="; extraTags = [ "hashicorpmetrics" ]; };
  "2.0.3" = { go = "go_1_27"; sha256 = "sha256-gCpOxXwtBtq6qN5EKQmj9IKJe/5DwCB+W/GUhLvQQ4I="; vendorHash = "sha256-UvgkQE5UJbbbEHFODnl1YeW2AGPvXul1hwswxPSbpNI="; extraTags = [ "hashicorpmetrics" ]; };
  "2.0.2" = { go = "go_1_27"; sha256 = "sha256-JpGrGCzszkjFin9BEAn/OxV/ewKW5Va2Z9uucCvi4xw="; vendorHash = "sha256-5TWeZCbKoQslAepdAgkbAif3GTTCf1IWU6HPbCi3NnQ="; extraTags = [ "hashicorpmetrics" ]; };
  "2.0.1" = { go = "go_1_27"; sha256 = "sha256-vMHiv3proDyKKloBbe/UCLOKSikNn8YkOuHLobsrpgg="; vendorHash = "sha256-uOUubg3rc92DuzwHvl4SzlndZQELfAhvi98ApzxuBkQ="; extraTags = [ "hashicorpmetrics" ]; };
  "2.0.0" = { go = "go_1_27"; sha256 = "sha256-5rCAcOXWQ6g2iK1d5wy/a/DZQC2xwwdpI1SscDX98C8="; vendorHash = "sha256-3/H7QgVOHtaUs6BOF7ATVgrA0cfNBbm940Axrvq2bKU="; extraTags = [ "hashicorpmetrics" ]; };

  "1.11.3" = { go = "go_1_27"; sha256 = "sha256-J+w53HlMlrXX5yKjDYhf3rSGt1pmOyNcPlOqyUrkLWE="; vendorHash = "sha256-67etQUjcPXz4VVpNXLVusQlEybxEqKfYQcNTNL4X8bA="; extraTags = [ "hashicorpmetrics" ]; };
  "1.11.2" = { go = "go_1_27"; sha256 = "sha256-0COOOLOwoKk9YTUCG1pTc5GIOS9vjUYV1+IHTfzeKjo="; vendorHash = "sha256-6pvbh+D/q0IlZc2NxSnMu3C0eLwHWjEUTknpnUBsv9w="; extraTags = [ "hashicorpmetrics" ]; };
  "1.11.1" = { go = "go_1_27"; sha256 = "sha256-xP3wSxDo59hme9G4+ATfGD0LTdf11+c/cSfPoKfeBLc="; vendorHash = "sha256-CXWaEwJCKzggyCrHsa+PrLnQNQKI8G14uWno2NAvOwU="; extraTags = [ "hashicorpmetrics" ]; };
  "1.11.0" = { go = "go_1_27"; sha256 = "sha256-ETC9zJVup/BLivsBWVez5/OLpl7cjdlIRACVK9ga3Io="; vendorHash = "sha256-WqGWEjaPicpmkARSEQ/bqw8+GSemh1fcM3pb4BGjZpU="; extraTags = [ "hashicorpmetrics" ]; };

  "1.10.5" = { go = "go_1_27"; sha256 = "sha256-NFH++oYWb6vQN6cOPByscI/ZBWDNy4YbcLiBMO3/jVU="; vendorHash = "sha256-QcTw9kKwoHIvXZoxfDohFG+sBs8OLvYPeygygDClsn8="; extraTags = [ "hashicorpmetrics" ]; };
  "1.10.4" = { go = "go_1_27"; sha256 = "sha256-lQtKSU0wcrU+HEUc6N/svpf5uAaWK68G5kY/tI2Sy8Q="; vendorHash = "sha256-tclD02oinoypx80TLni+DUpB5mYKRBqsmScp2VsUDc0="; extraTags = [ "hashicorpmetrics" ]; };
  "1.10.3" = { go = "go_1_27"; sha256 = "sha256-sDOo7b32H/d5OJ6CRyga1rZZk55bFTi4ynHL/aIH87w="; vendorHash = "sha256-bpCnpeRk329vUd9e6x7iCh+1ouSGd4o4Hq79K0qchJ8="; extraTags = [ "hashicorpmetrics" ]; };
  "1.10.2" = { go = "go_1_27"; sha256 = "sha256-7i/tMQwaEmLGXNarrdPzmorv+SHrxCzeaF3BI9Jjhwg="; vendorHash = "sha256-yq8xQ9wThPK/X9/lEHD8FCXq1Mrz0lO6UvrP2ipXMnw="; extraTags = [ "hashicorpmetrics" ]; };
  "1.10.1" = { go = "go_1_27"; sha256 = "sha256-fHLtLp2K0BPmN9SYL6xHay9h4zHsGAE8bqboID3J0HE="; vendorHash = "sha256-ZBCwZFrCauT0y/cMhrZow2I0fgbl4JrIEIjmtm/zVd4="; extraTags = [ "hashicorpmetrics" ]; };
  "1.10.0" = { go = "go_1_27"; sha256 = "sha256-WtxlgmtYASDm8JjSKF+laBO53EL6ZM36ecASMXXr4p8="; vendorHash = "sha256-a6lPhWfs9R6C+cgCecLara1ZqpS1WPngp6Z4nF3WwQQ="; extraTags = [ "hashicorpmetrics" ]; };

  "1.9.7" = { go = "go_1_27"; sha256 = "sha256-U02H6DPr1friQ9EwqD/wQnE2Fm20OE5xNccPDJfnsqI="; vendorHash = "sha256-9GnwqkexJAxrhW9yJFaDTdSaZ+p+/dcMuhlusp4cmyw="; };
  "1.9.6" = { go = "go_1_27"; sha256 = "sha256-j+3ecQsFicdYX4GddwaKEwoIFu88kdjI5Kl8bHUQQwE="; vendorHash = "sha256-frHIP86NsW6C9GRdPaZQc3PilolXJ2ojaNZYlrMcbOg="; };
  "1.9.5" = { go = "go_1_27"; sha256 = "sha256-NIv3QPSYoYrDQxxtNDHc3DdBLb45oUdA5Jyjke+XzD8="; vendorHash = "sha256-y4WBOSfkRYNQRWu5B/j2JBLPAxJ1fyLD0DEAjB10Sl8="; };
  "1.9.4" = { go = "go_1_27"; sha256 = "sha256-yhOyHfD5099dCY7lIJzTb8tQrqQ86N8HVtSk5mB7saY="; vendorHash = "sha256-Cxjgs4Hmv0sq11OpvYLnNcc76ojwqwcxMmCZT5Or0f4="; };
  "1.9.3" = { go = "go_1_27"; sha256 = "sha256-KjVr9NIL9Qw10EoP/C+2rjtqU2qBSF6SKpIvQWQJWuo="; vendorHash = "sha256-paUI5mYa9AvMsI0f/VeVdnZzwKS9gsBIb6T4KmugPKQ="; };
  "1.9.2" = { go = "go_1_27"; sha256 = "sha256-HIyRzujAGwhB2anbxidhq5UpWYHkigyyHfxIUwMF5X8="; vendorHash = "sha256-YIOTdD+oRDdEHkBzQCUuKCz7Wbj4mFjrZY0J3Cte400="; }; # don't use
  "1.9.1" = { go = "go_1_27"; sha256 = "sha256-kqOlIRKaYr4nHxWfviPRvJRq+vsMH7InYdlD99Il4+Q="; vendorHash = "sha256-Ss/qwQ14VUu40nXaIgTfNuj95ekTTVrY+zcStFDSCyI="; };
  "1.9.0" = { go = "go_1_27"; sha256 = "sha256-MJNPYSH3KsRmGQeOcWw4VvDeFGinfsyGSo4q3OdOZo8="; vendorHash = "sha256-Ss/qwQ14VUu40nXaIgTfNuj95ekTTVrY+zcStFDSCyI="; };

  "1.8.4" = { go = "go_1_27"; sha256 = "sha256-BzLvALD65VqWNB9gx4BgI/mYWLNeHzp6WSXD/1Xf0Wk="; vendorHash = "sha256-0mnhZeiCLAWvwAoNBJtwss85vhYCrf/5I1AhyXTFnWk="; };
  "1.8.3" = { go = "go_1_27"; sha256 = "sha256-u1R5lG9fpIbAePLlDy+kk2hQpFdT1VIY0sMskHJZ19w="; vendorHash = "sha256-5Gn37hFVDkUlyv4MVZMH9PlpyWAyWE5RTFQyuMIA/Bc="; };
  "1.8.2" = { go = "go_1_27"; sha256 = "sha256-deVLC7yGgLHCauq+3h0Uu5ln5omoeV8/FkVtQM9CEXc="; vendorHash = "sha256-Pr38tRzym8UFPZKs9367xOZJ9P5OHotwwClorcSgOys="; };
  "1.8.1" = { go = "go_1_27"; sha256 = "sha256-twk3gCzGSl0gF2uPvarDuT4lWSWd9AV2PWUm2mBJpag="; vendorHash = "sha256-sD3OboMQ5gJVz2+o0Rgpbco3YgibAOHUJUSiyxiG5OA="; };
  "1.8.0" = { go = "go_1_27"; sha256 = "sha256-j/9wvnxYhv6h344904cO2Fi6pNeSV5IfcqS4mSjDqpo="; vendorHash = "sha256-jNdLLs/mfARl5Uk9RalwSDFLAKqIISEkek3l1wV8EYE="; };

  "1.7.7" = { go = "go_1_27"; sha256 = "sha256-4nuRheidR6rIoytrnDQdIP69f+sBLJ3Ias5DvqVaLFc="; vendorHash = "sha256-ZuaD8iDsT+/eW0QUavf485R804Jtjl76NcQWYHA8QII="; };
  "1.7.6" = { go = "go_1_27"; sha256 = "sha256-rEWXQwkW/muX3D0An3WmHCoboPACFCrSG7Tyzor2wnQ="; vendorHash = "sha256-95yUtNfN/50LjWHHReaB4/riUqy8J67099bP8Ua7gRw="; };
  "1.7.5" = { go = "go_1_27"; sha256 = "sha256-uwPAmmxxlPp5NuuCUTv5VykX+q2vbA0yCRoblrJPP1g="; vendorHash = "sha256-xu1odCHUO3cv0ldXj3T8aM+fqPzc4r1gyFWsiuyzOpU="; };
  "1.7.4" = { go = "go_1_27"; sha256 = "sha256-iyY899W/uwP/wQcarKufSpJdXRAtwDxT6yw5vrB6Xmk="; vendorHash = "sha256-yPf19IRTq+LAaoHsEFVuPJLapFxH3o16y0PbYW0ehiw="; };
  "1.7.3" = { go = "go_1_27"; sha256 = "sha256-Rl/bDglO87kbtxFCy0eiTQVJCAwPobQI4GJQOflvXhk="; vendorHash = "sha256-M8lGzUvPY8hNhN9ExHasfnLhe+DYBb86RXr1wdrRbgw="; };
  "1.7.2" = { go = "go_1_27"; sha256 = "sha256-tFmsX9C++nuUBqLjjpMMyVCwQHn4nlB3OywIPMYE32Q="; vendorHash = "sha256-iMEEBDxK7ALa19GMIabofzq557aXcYpt0H3/jAKnBBM="; };
  "1.7.1" = { go = "go_1_27"; sha256 = "sha256-dlKlpgQRug/72UmIogOkKNGBT3sPjgGVVuvzHZ4vh3c="; vendorHash = "sha256-MZmhFdZZBkKZDgON1ewVm9Z9jZ1EULp/yMT9q6fCqIw="; };
  "1.7.0" = { go = "go_1_27"; sha256 = "sha256-7l7HBs5FymSTDXQzHCPpD35bFyz7zsA0ZnYiwTkd2Ts="; vendorHash = "sha256-MZmhFdZZBkKZDgON1ewVm9Z9jZ1EULp/yMT9q6fCqIw="; };
}
