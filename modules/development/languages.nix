{ pkgs, ... }:

{

  documentation.enable = false;

  environment.systemPackages = with pkgs; [
    # Python
    ruff
    uv
    #rembg
    (python314.withPackages (ps: with ps; [
      matplotlib
      rembg
      pyside6
    ]))

    # PHP
    php

    # Rust
    rustc
    rustfmt
    cargo
    clippy

    # C / C++
    gcc
    gnumake
    cmake
    pkg-config
    ninja

    # Qt / QML
    qt6.qttools
    qt6.qtbase
    qt6.qmake
    qt6.qtquick3d
    qt6.qtdeclarative

    # Java
    openjdk
    jdk17
    jdk21
    jdk25
  ];
}
