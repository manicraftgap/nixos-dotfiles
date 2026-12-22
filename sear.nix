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
          "startpage"
          "mojeek"
          "wikipedia"
        ];
      };

      engines = [
        { name = "startpage"; disabled = false; }
        { name = "mojeek";    disabled = false; }
      ];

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

      outgoing = {
        request_timeout = 6.0;
        max_request_timeout = 12.0;
        pool_connections = 100;
        pool_maxsize = 20;
        enable_http2 = true;
      };
    };
  };
}
