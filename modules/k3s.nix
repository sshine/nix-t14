{ ... }:
{
  flake.nixosModules.k3s =
    { lib, pkgs, ... }:
    {
      services.k3s = {
        enable = true;
        role = "server";
        extraFlags = [
          "--write-kubeconfig-group=k3s"
          "--write-kubeconfig-mode=0640"
        ];
      };

      # Start by hand with `systemctl start k3s`; it races NetworkManager on boot
      # and during activation, dying on a missing default route.
      systemd.services.k3s.wantedBy = lib.mkForce [ ];

      networking.firewall.allowedTCPPorts = [ 6443 ];
      users.groups.k3s = { };
      users.users.sshine.extraGroups = [ "k3s" ];
      environment.systemPackages = [ pkgs.k3s ];
    };
}
