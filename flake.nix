{
  description = "hyprland";

  nixConfig = {
    extra-substituters = [
      "https://cache.nixos.org"
      "https://hyprland.cachix.org"
      "https://nix-community.cachix.org"
      "https://zen-browser.cachix.org"
    ];
    extra-trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCUSjDg="
      "zen-browser.cachix.org-1:nocWVkADxTz+7HyJHRXbD3xKUCerRiAKjFxGQKQ6V4g="
    ];
  };

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";

    hyprland.url = "git+https://github.com/hyprwm/Hyprland?submodules=1";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    vicinae = {
      url = "github:vicinaehq/vicinae";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    vicinae-extensions = {
      url = "github:vicinaehq/extensions";
      flake = false;
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia/legacy-v4";
      inputs.nixpkgs.follows = "nixpkgs";
      # Upstream noctalia-qs does not build against Qt 6.12. This fork
      # keeps the v4 shell and completes the PipeWire meta types moc needs.
      inputs.noctalia-qs.url = "github:DBeidachazi/noctalia-qs/v0.0.13";
      inputs.noctalia-qs.inputs.nixpkgs.follows = "nixpkgs";
    };

    silentSDDM = {
      url = "git+https://github.com/uiriansan/SilentSDDM";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "https://github.com/0xc000022070/zen-browser-flake/archive/main.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Private; path checkout so nixos-rebuild does not need a GitHub token.
    byancasay = {
      url = "path:/home/fabvarisco/Developer/rust-byanca-cli";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs:  import ./outputs.nix inputs;
}
