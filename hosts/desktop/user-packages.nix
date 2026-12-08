{ pkgs, pkgsStableUnfree, inputs, ... }:

with pkgs; [
  # Utility:
  yt-dlp
  unzip
  hdparm
  vulkan-tools
  patchelfUnstable
  mpvpaper
  keepassxc
  gparted
  cava
  kdePackages.ark
  kdePackages.okular
  qbittorrent
  xxd
  hexedit
  qpwgraph

  # Development:
  git
  lazygit
  gef
  ghidra-bin
  kdbg
  strace
  scanmem
  cloc
  imhex

  # Gaming:
  luanti
  protonup-ng
  steam
  prismlauncher
  steamtinkerlaunch
  easyrpg-player

  # Web browsing:
  tor-browser

  # productivity:
  kdePackages.kdenlive
  kdePackages.ghostwriter
  krita
  inkscape
  blender
  obs-studio
  libreoffice-qt6
  blender
  obsidian

  # Entertainment:
  mpv

  # Containerisation:
  podman
  distrobox
  boxbuddy
  podman-tui

  # Communication:
  pkgsStableUnfree.discord
  irssi

  wayvr
  wivrn

  inputs.msc.packages.x86_64-linux.release
]
