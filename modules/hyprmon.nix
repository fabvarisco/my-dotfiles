{ pkgs, lib, ... }:

# nixpkgs hyprmon 0.0.17 still applies via `hyprctl keyword monitor`, which
# Hyprland 0.55+ Lua configs reject ("unknown request" / use eval).
# Upstream fixed this after v0.0.17 with `hyprctl eval hl.monitor({ ... })`.
{
  nixpkgs.overlays = [
    (final: prev: {
      hyprmon = prev.hyprmon.overrideAttrs (old: {
        version = "0.0.17-unstable-2026-11-03";
        src = prev.fetchFromGitHub {
          owner = "erans";
          repo = "hyprmon";
          rev = "48e118c843ec842041f479c081334cecaef96bf8";
          hash = "sha256-4hOh+S+3PIvnNuaUoYL2Ig0eXaqr9OzMdu2rq0HKa54=";
        };
        vendorHash = "sha256-pMguNl6oHc1A9D5FQ9+k2hVplrujceVeVyYZr6IEh6U=";
      });
    })
  ];
}
