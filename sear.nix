{ config, pkgs, lib, ... }:

{
  services.searx = {
    enable = true;
    package = pkgs.searxng;
    environmentFile = "/etc/searxng.env";

    settings = {
      use_default_settings = {
        engines.keep_only = [
          "duckduckgo"
          "yahoo"
          "brave"
          "startpage"
          "mojeek"
          "wikipedia"
        ];
      };

      server = {
        bind_address = "127.0.0.1";
        port = 5000;
        secret_key = "@SEARX_SECRET_KEY@";
        limiter = false;
        method = "GET";
      };

      search = {
        formats = [ "html" ];
      };
    };
  };
}
