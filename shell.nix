{ pkgs ? import <nixpkgs> {} }: pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    minizip-ng
    nixd
    yq
  ]; 
}
