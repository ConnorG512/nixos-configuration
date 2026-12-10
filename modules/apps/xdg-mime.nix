{ ... }:

{
  xdg.mime = {
    enable = true;
    defaultApplications = {
      # Application
      "application/pdf" = [
        "okular.desktop"
        "firefox.desktop"
      ];

      "inode/directory" = "org.gnome.Nautilus.desktop";

      "application/x-krita" = "krita.desktop";

      "application/x-blender" = "blender.desktop";

      # Image
      "image/png" = [
        "org.kde.gwenview.desktop"
        "krita.desktop"
        "firefox.desktop"
      ];

      "image/jpeg" = [
        "org.kde.gwenview.desktop"
        "krita.desktop"
        "firefox.desktop"
      ];

      # Audio
      "audio/mp4" = [
        "audacious.desktop"
        "vlc.desktop"
      ];

      "audio/mp3" = [
        "audacious.desktop"
        "vlc.desktop"
      ];

      "audio/flac" = [
        "audacious.desktop"
        "vlc.desktop"
      ];

      # Video
      "video/mp4" = [
        "vlc.desktop"
        "firefox.desktop"
      ];
      
      "video/webm" = [
        "vlc.desktop"
        "firefox.desktop"
      ];
      
      "video/x-matroska" = [
        "vlc.desktop"
        "firefox.desktop"
      ];

      "video/quicktime" = [
        "vlc.desktop"
        "firefox.desktop"
      ];

      # Text
      "text/plain" = [
        "nvim.desktop"
        "vim.desktop"
        "firefox.desktop"
      ];

    };
  };
}
