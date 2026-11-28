let
  # Fixed 26.11 source for both runtime tools and generated-configuration validation.
  source = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/3068c73a96a6979ee8e72e7196577d0bd842d412.tar.gz";
    sha256 = "027jfiydhpg5wq62wmyk029b8d37kg07gyipf4cvbxj6pdniqwag";
  };
  pkgs = import source { config = {}; overlays = []; };
in
pkgs.mkShellNoCC {
  packages = with pkgs; [ python3 gitMinimal nix bashInteractive coreutils cacert ];
  NIX_PATH = "nixpkgs=${source}";
  SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
  NIX_SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
}
