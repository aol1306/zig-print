let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/archive/e1ebeec86b771e9d387dd02d82ffdc77ac753abc.tar.gz";
  pkgs = import nixpkgs {};
in

pkgs.mkShellNoCC {
  packages = with pkgs; [ zig ];
}
