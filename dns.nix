{pkgs, ...}:
{
  networking.networkmanager.dns = "systemd-resolved";

  networking.networkmanager.connectionConfig = {
    "ipv4.ignore-auto-dns" = true;
    "ipv6.ignore-auto-dns" = true;
  };

  services.adguardhome = {
    enable = true;
    host = "127.0.0.1";   # web UI at http://127.0.0.1:3000
    port = 3000;
    settings = {
      dns = {
        bind_hosts = [ "127.0.0.1" ];
        port = 53;
        upstream_dns = [ "tls://1.1.1.1" "tls://1.0.0.1" ];
        bootstrap_dns = [ "1.1.1.1" "1.0.0.1" ];
      };
      filtering = {
        filtering_enabled = true;
        parental_enabled = true;   # AdGuard's adult-content check
      };
      filters = [
        { enabled = true; id = 1; name = "HaGeZi NSFW";
          url = "https://raw.githubusercontent.com/hagezi/dns-blocklists/main/adblock/nsfw.txt"; }
      ];
      user_rules = [ "@@||cineby.ninja^" ];   # allowlist
    };
  };

  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNS = [ "127.0.0.1" ];
      FallbackDNS = [ "127.0.0.1" ];
      DNSOverTLS = "false";   # local server, no TLS needed
      Domains = [ "~." ];
    };
  };
}
