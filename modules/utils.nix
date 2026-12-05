{ pkgs, inputs, ... }:

let
  # Force native Wayland + PipeWire capture so full-monitor share works on Hyprland
  # (stock CEF build stays on XWayland and friends see a black screen).
  teamspeak6-wayland = pkgs.symlinkJoin {
    name = "teamspeak6-client-wayland";
    paths = [ pkgs.teamspeak6-client ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/TeamSpeak \
        --add-flags "--ozone-platform=wayland" \
        --add-flags "--enable-features=WebRTCPipeWireCapturer,WaylandWindowDecorations"
    '';
  };
in
{
  # Logitech Unifying / Lightspeed / Centurion (G522 headset battery, EQ, RGB via Solaar).
  # Audio itself needs no proprietary driver — PipeWire/ALSA handle the USB sound device.
  # programs.solaar.enable also turns on hardware.logitech.wireless (udev rules).
  programs.solaar = {
    enable = true; # solaar 1.1.20+ has G522 Centurion support
    userService.enable = true;
  };

  environment.systemPackages = with pkgs; [
    inputs.zen-browser.packages.${pkgs.system}.default
    gum
    unzip
    zip
    p7zip
    btop
    imv
    mpv
    vlc
    cava
    cmatrix
    tty-clock
    tenki
    krabby
    teamspeak6-wayland
    protonvpn-gui
    wireguard-tools
  ];
}
