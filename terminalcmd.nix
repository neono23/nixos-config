{pkgs, lib, ...}:

{
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc
    zlib
    fuse3
    icu
    libunwind
    libuuid
    glib
    libX11
    libXext
    libXrender
    libXtst
    libXi
    libXrandr
    libXcursor
    freetype
    fontconfig
    libICE
    libSM
    openssl
    curl
    fontconfig.lib 
    libGL
    libxkbcommon 
    libXfixes
    libXinerama
    libXcomposite
    libxcb
    libffi
    expat
    libpng
    libjpeg
    harfbuzz
    vulkan-loader
    libglvnd
    wayland
    alsa-lib
    udev
  ];
  environment.systemPackages = with pkgs; [ usbutils ];
}
