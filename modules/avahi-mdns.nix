{ ... }:
{
  flake.nixosModules.avahi-mdns =
    { ... }:
    {
      services.avahi = {
        enable = true;
        nssmdns4 = true;
        # Let CUPS and cups-browsed receive mDNS answers and advertise queues.
        openFirewall = true;
      };
    };
}
