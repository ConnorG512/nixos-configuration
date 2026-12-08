{ pkgsStableUnfree, ... }:

{
  programs.localsend = {
    package = pkgsStableUnfree.localsend;
    enable = true;
    openFirewall = true;
  };
}
