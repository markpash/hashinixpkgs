{ lib, pkgs, fetchFromGitHub }:

lib.attrsets.mapAttrs'
  (
    version: { go, sha256, vendorHash, extraTags ? [ ] }:
    lib.attrsets.nameValuePair ("consul_" + (builtins.replaceStrings [ "." ] [ "_" ] version)) (
      (import ./consul.nix) {
        inherit lib fetchFromGitHub version sha256 vendorHash extraTags;
        buildGoModule = pkgs.buildGoModule.override { go = pkgs.buildPackages.${go}; };
      }
    )
  )
{
  "2.1.1" = { go = "go_1_27"; sha256 = "sha256-PRQLOMJoayju4qcBFoXQeSdZ2ll4P7FHBaEmisR5Wfc="; vendorHash = "sha256-vOqeucanPgA9/x+lspcpLV0g4ylhxZefMCKsNVRDB0w="; extraTags = [ "hashicorpmetrics" ]; };
  "2.1.0" = { go = "go_1_27"; sha256 = "sha256-fXkp9/EyZ/SqyUnxXZw/zwf9MO0dmO0Mpbmrygnw3oQ="; vendorHash = "sha256-KPZzFrI9mhe152et9/VGamUCNMbpVlNF2c5VaPQWwz4="; extraTags = [ "hashicorpmetrics" ]; };

  "2.0.4" = { go = "go_1_27"; sha256 = "sha256-vjGlxmruHuIfBjmw/KHOm6xoKMAsZ+fVpfx+93nFJc8="; vendorHash = "sha256-rUYjQqEoZ4RzhJIGYot7LXbwLFmfWEie8F7F6Oczh4Q="; extraTags = [ "hashicorpmetrics" ]; };
  "2.0.3" = { go = "go_1_27"; sha256 = "sha256-VhjTMHfsbo9MFw/YkQ3AGcxEIM2Cq4LoTbDI6se0xHY="; vendorHash = "sha256-MzbMG9mg/7RsQyAL50ob06Y/PZdF1W30e3Pfe9XAvvo="; extraTags = [ "hashicorpmetrics" ]; };
  "2.0.2" = { go = "go_1_27"; sha256 = "sha256-Xt9Rch4pSSUb1/KI+W3fn++Jlm7ZtYNxSo9hOjXXEhw="; vendorHash = "sha256-C532h7n/2E2vYQO02EcznnF8s/eI5r7qGoB5NEiiHEg="; extraTags = [ "hashicorpmetrics" ]; };
  "2.0.1" = { go = "go_1_27"; sha256 = "sha256-s2TGaFThGBf2KLCga+cugCx3E1prxZLJTeNqmin4VWg="; vendorHash = "sha256-SzglXLjhrvDJ3GQASIxHtu6pNzvBvoJFoaxlRA85VfU="; };
  "2.0.0" = { go = "go_1_27"; sha256 = "sha256-um24scvOR8M1vUJZWsqL4gSYpmbbqXmg6UWR/Rt49NI="; vendorHash = "sha256-2G6+14zY1at/sUloQcR5VU+TWX7teqncs0ZvOZdBYl0="; };

  "1.22.7" = { go = "go_1_27"; sha256 = "sha256-lcb2Dbr5rpNbtstEk7kQxEYHdN3/FQEHFH+NIa6czDU="; vendorHash = "sha256-tFa8UKeaAQR4q+WpRl/u5P+TpjdBh9Gf6bVQcwzP5QQ="; };
  "1.22.6" = { go = "go_1_27"; sha256 = "sha256-UgUhTiDfbKqS0uMEfXzm9j8eNT6UKEQ6OidMQB+KlcI="; vendorHash = "sha256-sovOseYC72zUPY9WHDgemU7HcDpJzcsQsRALgHveins="; };
  "1.22.5" = { go = "go_1_27"; sha256 = "sha256-xYtGdz21gwZf7BNueXrsYLNhMToJ0INRi96H2lHmCMQ="; vendorHash = "sha256-vw/OmMv9n+WHnpAEdCgb5OGpdt0d7oIf26Zc5LbJWXM="; };
  "1.22.4" = { go = "go_1_27"; sha256 = "sha256-Ly2+mS9pGR0M0yFojR2WWDzEJZ1hZPaOzd8iHeRZxaU="; vendorHash = "sha256-vw/OmMv9n+WHnpAEdCgb5OGpdt0d7oIf26Zc5LbJWXM="; };
  "1.22.3" = { go = "go_1_27"; sha256 = "sha256-DFOen+jxuRC3N5qS/oYztvigh/LN5i0nI5jUKMgBZBY="; vendorHash = "sha256-fpuNYkApsWFl5hXHeTVOkg3uE5wqqe4/hu8fMLJM8YU="; };
  "1.22.2" = { go = "go_1_27"; sha256 = "sha256-OsBLXz+LsxCgaFuI+ZZ9c3gWsOgxUeMZOXeJ4S9ZWZU="; vendorHash = "sha256-EIVY07W28LmDBEkFgsJM1Ln5sluUMysJXuT3Tfvi8K0="; };
  "1.22.1" = { go = "go_1_27"; sha256 = "sha256-WlaJtiFlfLpdMATWHPbMneCqKzNcIRJrlf5TlbZgH8U="; vendorHash = "sha256-QthyylbEkyfDPJIzIyL4u+d92MTZxIjZHBW39AZKmzo="; };
  "1.22.0" = { go = "go_1_27"; sha256 = "sha256-2h2Fie01twLuGHsJZCDHyuLxPxmzEgj4Nxi6lYr7Qkc="; vendorHash = "sha256-Ag4VJ3rS7tHtkp+pjsFML/m74CBhr4vaVGqoLS9IpTw="; };

  "1.21.5" = { go = "go_1_27"; sha256 = "sha256-x5e0DhJ3qMh51E+bEIzl0JmH7bvdicVgOa0l1Qix9vI="; vendorHash = "sha256-PZtLz7jqtqYcBO/xrE/tE4vqNstLq9Iv20eWnW5xloQ="; };
  "1.21.4" = { go = "go_1_27"; sha256 = "sha256-z2hyEqC8SnIac01VjB2g2+RAaZEaLlVsqBzwedx5t4Q="; vendorHash = "sha256-fWdzFyRtbTOgAapmVz1ScYEHCZUx7nfqw0y2v4aDuic="; };
  "1.21.3" = { go = "go_1_27"; sha256 = "sha256-mWwDAlHbG0L/9xNAmUxAj2S5dDaWZaah/OWPndBRRWE="; vendorHash = "sha256-jb/oUcqMHNBlDgqYNDai2Q9ChA98JGXwFHWNxnrMpaU="; };
  "1.21.1" = { go = "go_1_27"; sha256 = "sha256-bkBjKvSJapkiqCKENR+mG3sWYTBUZf9klw2UHqgccdc="; vendorHash = "sha256-06tLz04hFZ2HqpetKMRfFY2JJI4TgedzKYpwcVbemfU="; };
  "1.21.0" = { go = "go_1_27"; sha256 = "sha256-KNBsOKd+GzxhmvM2aItnoYpob8cZ7Wzjp1fi7IRlLnk="; vendorHash = "sha256-l0fhZVsaoQnKVN2/3ioS/T7YSNTarOy84PxZ9Xx40t4="; };

  "1.20.6" = { go = "go_1_27"; sha256 = "sha256-R7Bf3hmkn+b6SOxAhy4pFUuyDbywBcOdEB+/M2IeFA8="; vendorHash = "sha256-SHTwfwMHQOnqr0LOb2xxS261qZVVpUnxgl/Tdb0Rmv4="; };
  "1.20.5" = { go = "go_1_27"; sha256 = "sha256-dBx/WHi+qFrOyA0lIjvARcAZ96WvHCjVs94XicSL5L0="; vendorHash = "sha256-rQDVXMLXI2/D4SNLfs3CT4chDnzhh1aU5xuMMBDMhLI="; };
  "1.20.4" = { go = "go_1_27"; sha256 = "sha256-pvTHrFrnRSprsbIPenVPVnnmU59OQCZc9DF+8wcWJ3A="; vendorHash = "sha256-hAnIKuFtS6l4nhq8bTcHkvW43FT6K8+0FglRRNfDtPg="; };
  "1.20.3" = { go = "go_1_27"; sha256 = "sha256-Bgzanv7z2mVtzp6UC5mxzkYaE82ULioVmaXN2DqJ4LI="; vendorHash = "sha256-Sa6OcRMgx1WUXVNbgSAR+2KWYlc6b/50ZqPS8/ycBkI="; };
  "1.20.2" = { go = "go_1_27"; sha256 = "sha256-pUKX94OgJ2PTchBokAI5QzLxvdzQjcePrKHEiB782hc="; vendorHash = "sha256-pH9KVyHgSULZ+fuUSDIXOzLhrdhsbJEom67k6jaW31E="; };
  "1.20.1" = { go = "go_1_27"; sha256 = "sha256-nYWrJB98S2zPSBu8ZIHejnLP5OQyPxpJGLdLenGHzHM="; vendorHash = "sha256-SkDvac2mZOB6RMETv/qhjHyaCjjIYmlON42+ZZ6FTlI="; };
  "1.20.0" = { go = "go_1_27"; sha256 = "sha256-yHhaaZZ/KxQk8RVkqNfyfWTPS5K+BhckcxqdC5gN+ko="; vendorHash = "sha256-7Nw2zuTyAR7mzxFkeOuhbh9OAlshZA0JKOVQdckIF90="; };

  "1.19.2" = { go = "go_1_27"; sha256 = "sha256-BDEKnwX4OZ9eRvcZ3StpJTJM4P0/VvQGEQyaPg0AJhM="; vendorHash = "sha256-n37MNBWMQnX6nMV7FvWF8acO5W4Y3GHzZj2rkulZruY="; };
  "1.19.1" = { go = "go_1_27"; sha256 = "sha256-UMKXI16QQHV9I+kH62KRbZCEcQLXkBwB6o/lqtCZa78="; vendorHash = "sha256-l1+KVygh0TuvN45UmU/bXksjHBTZZ6jt54nZtR9f+II="; };
  "1.19.0" = { go = "go_1_27"; sha256 = "sha256-GO2BfdozsAo1r4iSyQdAEG8Tm6OkJhSUrH3bZ9lWuO8="; vendorHash = "sha256-h3eTCj/0FPiY/Dj4cMj9VqKBs28ArnTPjRIC3LT06j0="; };

  "1.18.2" = { go = "go_1_27"; sha256 = "sha256-9feeWsCAZKip+AYUJTCcqFOTfxsUFMzTRqHjo/Pptho="; vendorHash = "sha256-bBc3qgPUOmR8c/sFyiskePKLKjHTQcWVTLY6esFIRTc="; };
  "1.18.1" = { go = "go_1_27"; sha256 = "sha256-r1xdz1rjvbvB93hRpvTNQwSqQLOJwqMhqCiXdIttY10="; vendorHash = "sha256-DcpEHJ88Ehz5m+ddMd44mYTz0agwYhoels5jWJzu1EM="; };
  "1.18.0" = { go = "go_1_27"; sha256 = "sha256-Xhh6Rrcv/FoBjzhWR59gQ/R4A3ynqWYS8djNe3CnGCE="; vendorHash = "sha256-pNFjLXjtgsK8fjCCmjYclZw1GM4BfyzkTuaRCRIMJ3c="; };

  "1.17.3" = { go = "go_1_27"; sha256 = "sha256-uJN28p2fPQBBkqnlUWrlBwTNfmHr3Pn/4JiMbOBBppI="; vendorHash = "sha256-ToSCLAX+rNcUTnBBVWkWhLX+wjy7Y4vGLKuny1Ye3kY="; };
  "1.17.2" = { go = "go_1_27"; sha256 = "sha256-zfJZUDR6GJlJbnLIXa5duq8VOG0WUN+FP5BLQ4EgPKM="; vendorHash = "sha256-bKiKfLq/kbZYziUyD2v1o9X2Gs6uiqzPSYWE4cpeU9Q="; };
  "1.17.1" = { go = "go_1_27"; sha256 = "sha256-z6pO9+fQ+0jeYM3wCG8T/1C5aSeSZITj+f8TmGxR+Gw="; vendorHash = "sha256-Xt7azJS65B53jYPWLytNaGQv3Poy+3j4ak1Jq68vZRI="; };
  "1.17.0" = { go = "go_1_27"; sha256 = "sha256-fAcgO7r0GrL2GrsX7flezhbQMcg+YBH6Lrn7BW2XMwM="; vendorHash = "sha256-xxREyw7xgx9Zp7nua1yq39TioWvRQXOhWqYaK6eJaOc="; };

  "1.16.6" = { go = "go_1_27"; sha256 = "sha256-4bEM88SErwo3YS8TzT8RDrP82AsVonHxzvG8Wm1/K9g="; vendorHash = "sha256-i0nDoc+5Cr6NEC4ALCiiXdzIA/Yhgyqf/vn2ACwwFtk="; };
  "1.16.5" = { go = "go_1_27"; sha256 = "sha256-maV4A3Um+EBXnX7FezmRgN1n63EU+lBxNLPx2aZOhRg="; vendorHash = "sha256-AbagvSGEM/sZ6PSmxwjEySL7lzfdHaHrOJ3o0R7I+GA="; };
  "1.16.4" = { go = "go_1_27"; sha256 = "sha256-49SGkRdFSQRhe6G8cuTTJKqg3bigoB10QvZcGvoWuGg="; vendorHash = "sha256-cUfXSks49IlQ5BeZHxrzs7u4ikS4bcT68oiwe+wrpRk="; };
  "1.16.3" = { go = "go_1_27"; sha256 = "sha256-XxT+66CNuDeVBoaNhlgET5bJYB/KDCjcO0RDmyI6S9o="; vendorHash = "sha256-WNvdHT915GSTFhZZfoi/MCHAjzBVYkhUiPNPw5GDT4s="; };
  "1.16.2" = { go = "go_1_27"; sha256 = "sha256-8hm/9gS6aZDMxGc+wAriEY58GP/zx8o+IZsMa4+8T94="; vendorHash = "sha256-0GL/M/fwrwFUgiBm7WBsVPMf98PchQEdcidfjRYZe54="; };
  "1.16.1" = { go = "go_1_27"; sha256 = "sha256-EEreAhxBQm6Wj1JFGfC9Ql3NARPXNOhqZkzIDJ2NMkg="; vendorHash = "sha256-zERHmtmGrPrUPJ2fFc+J0pWKLKQc9TTSFkN2RUOXOoM="; };
  "1.16.0" = { go = "go_1_27"; sha256 = "sha256-7F0kutAWyi22OxI242P8m1Aoj+l/7F91wmxDSt4ttyA="; vendorHash = "sha256-aZRW+z9oW7if+yMOrETNXFC521Wo0feq1FDv8/Q4ejY="; };
}
