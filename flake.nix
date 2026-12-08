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
    twintaillauncher = {
       url = "github:Yuna404/TwintailFlake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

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
    #sonora.url = "github:sonorahq/sonora";

    # ==========================================================================
    # HYPRLAND
    # ==========================================================================
    # hyprnix.url = "github:hyprwm/hyprnix";
    hyprland = {
      url = "github:hyprwm/Hyprland";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    # ==========================================================================
    # QUICKSHELL
    # ==========================================================================
    quickshell = {
      url = "git+https://git.outfoxxed.me/outfoxxed/quickshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    # ==========================================================================
    # OozeShell Etc...
    # ==========================================================================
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
      # url = "github:noctalia-dev/umbriel";
      # inputs.nixpkgs.follows = "nixpkgs";
    # };

  };

    # ==========================================================================

  outputs = { self, nixpkgs, nixpkgs-unstable, ... }@inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit inputs;
        
        pkgsUnstable = nixpkgs-unstable.legacyPackages.x86_64-linux;
      };

      modules = [
        ./configuration.nix
      ];
    };
  };
}
