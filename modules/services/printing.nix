{ pkgs, ... }:

{
  # ─────────────────────────────────────────────
  # Printing HP Printer
  # ─────────────────────────────────────────────
  services.printing = {
    enable = true;
    # drivers = [ pkgs.hplip ];
  };

  # hardware.sane = {
  #   enable = true;
  #   extraBackends = [ pkgs.hplip ];
  # };
}
