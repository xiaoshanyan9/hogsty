{ lib, ... }:
{
  catppuccin.delta = {
    enable = true;
    flavor = "mocha";
  };

  xdg.configFile."git/config".text = lib.mkAfter ''
    [delta "catppuccin-mocha"]
    	minus-emph-style = bold syntax "#631933"
    	minus-style = syntax "#351c2f"
    	plus-emph-style = bold syntax "#2b502d"
    	plus-style = syntax "#222f2e"
    	map-styles = \
    		bold purple => syntax "#382942", \
    		bold blue => syntax "#1e2748", \
    		bold cyan => syntax "#1d2d3c", \
    		bold yellow => syntax "#372c2c"
  '';
}
