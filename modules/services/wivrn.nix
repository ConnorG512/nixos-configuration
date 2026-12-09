{ ... }:

{
  services.wivrn = {
    enable = true;
    autoStart = true;
    steam = {
      enable = true;
      importOXRRuntimes = true;
    };
    openFirewall = true;
  };
}
