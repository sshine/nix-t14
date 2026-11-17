# The calendar dashboard, on Super+Return.
#
# The module from its own flake does the work: a user service bound to the graphical
# session, and the keybinding. Super+Return rather than Super+space, which is GNOME's
# own switch-input-source and already taken here.
#
# If the key does nothing after a rebuild, it is the dconf list: GNOME keeps every
# custom keybinding in one array, the module sets that array as a system default, and a
# user who has added a shortcut through Settings has an array of their own in
# ~/.config/dconf/user that shadows it. `services.glimt.portal = true` with
# `shortcut = null` sidesteps that by having glimt register the shortcut itself.
#
# The packages are the prebuilt release artifacts rather than the source build, so a
# flake bump copies the AppImage and the static client instead of compiling the Rust
# workspace. The AppImage carries its own GTK, which also means it sees the host's
# font and icon directories rather than sharing the system's.
{ inputs, ... }:
{
  flake.nixosModules.glimt =
    { pkgs, ... }:
    let
      released = inputs.glimt.packages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      imports = [ inputs.glimt.nixosModules.default ];

      services.glimt = {
        enable = true;
        package = released.glimt-bin;
        controlPackage = released.glimtctl-bin;
      };
    };
}
