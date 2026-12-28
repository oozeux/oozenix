{
  description = "NixOS configuration";

  inputs = {
    # ==========================================================================
    # NIXPKGS
    # ==========================================================================
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    # ==========================================================================
    # TwintailLauncher
    # ==========================================================================
    # twintaillauncher = {
    #    url = "github:Yuna404/TwintailFlake";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    # ==========================================================================
    # PRISM LAUNCHER
    # ==========================================================================
    prismlauncher = {
      url = "github:PrismLauncher/PrismLauncher";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # ==========================================================================
    # Sonora
    # ==========================================================================
    # sonora = {
    #   url = "github:sonorahq/sonora/stable";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    # ==========================================================================
    # HYPRLAND
    # ==========================================================================
    hyprland = {
      url = "github:hyprwm/Hyprland";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    # ==========================================================================
    # QUICKSHELL
    # ==========================================================================
    quickshell = {
      url = "github:quickshell-mirror/quickshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    # ==========================================================================
    # OozeShell Etc...
    # ==========================================================================
    oozeaudio = {
      url = "github:oozeux/oozeaudio";
      inputs.nixpkgs.follows = "nixpkgs";
    }; 
    oozelogin = {
      url = "github:oozeux/oozelogin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    ooze-files = {
      url = "github:oozeux/ooze-files";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    oozewalls = {
      url = "github:oozeux/oozewalls";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    oozeshell = {
      url = "github:oozeux/oozedots";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    oozepm = {
      url = "github:oozeux/oozepm";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    # ==========================================================================
    # MANGOWM
    # ==========================================================================
     # mangowm = {
       # url = "github:mangowm/mango";
       # inputs.nixpkgs.follows = "nixpkgs-unstable";
    # };

    # ==========================================================================
    # UMBRIEL
    # ==========================================================================
    # umbriel = {
    #   url = "github:noctalia-dev/umbriel";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

  };

    # ==========================================================================

  outputs = { self, nixpkgs, nixpkgs-unstable, ... }@inputs:

  let
    system = "x86_64-linux";

    pkgsUnstable = import nixpkgs-unstable {
      inherit system;
      config.allowUnfree = true;
    };

  in {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit inputs pkgsUnstable;
      };

      modules = [
        ./configuration.nix
      ];
    };
  };
}
