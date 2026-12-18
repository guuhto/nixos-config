{ pkgs, ... }:
let
  script = pkgs.writeShellScript "lid-closed-display" ''
    # Give KScreen a moment to bring the outputs up after login
    sleep 5
    if ${pkgs.upower}/bin/upower -d | grep -q "lid-is-closed: *yes" \
      && ${pkgs.kdePackages.libkscreen}/bin/kscreen-doctor -o | grep -q "HDMI-A-1"; then
      ${pkgs.kdePackages.libkscreen}/bin/kscreen-doctor output.eDP-1.disable
    fi
  '';
in
{
  # KDE only reacts to the lid closing, not to booting with it already closed
  systemd.user.services.lid-closed-display = {
    Unit = {
      Description = "Disable the laptop panel when booting with the lid closed";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Service = {
      Type = "oneshot";
      ExecStart = "${script}";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
