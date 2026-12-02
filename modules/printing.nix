{ ... }:
{
  flake.nixosModules.printing =
    { ... }:
    {
      # CUPS, cups-filters, Ghostscript and the SMB backend, plus
      # cups-pk-helper so gnome-control-center can talk to CUPS through polkit.
      services.printing.enable = true;

      # The Brother HL-L2400DW advertises IPP Everywhere (PWG Raster, Apple
      # URF), so cups-filters can drive it without a vendor driver.
      #
      # cups-browsed only auto-creates queues for local IPP printers by
      # default; extend that to IPP Everywhere printers on the LAN so the
      # printer shows up in Firefox and GNOME without being added by hand.
      services.printing.browsedConf = ''
        CreateIPPPrinterQueues Everywhere
      '';
    };
}
