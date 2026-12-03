{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    python3
    vscode
    poetry
    jdk25
    clang
  ];
}
