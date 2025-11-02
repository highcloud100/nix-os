{ config, pkgs, ... }:

{
  imports = [
	./hardware-configuration.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Basic system config
  networking.hostName = "x1c12-highcloud-nixos";
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Seoul";

  i18n = {
  	defaultLocale = "en_US.UTF-8";
	inputMethod = {
		enable = true; 
		type = "kime";
 	};
  };

  users.users.yourUserName = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };

  services.xserver.enable = true;
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;

  services.xserver.xkb = {
    layout = "kr";
    variant = "kr104";
  };
	
  services.printing.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
	
  users.defaultUserShell = pkgs.fish;

  users.users.high = {
    isNormalUser = true;
    description = "high";
    extraGroups = [ "networkmanager" "wheel" ];
  };
	
  programs.firefox.enable = true;
  programs.fish.enable = true;

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    wget
    neovim
    kitty
    vscode
    obsidian
    fish
    git
    google-chrome
    spotify
  ];

  system.stateVersion = "25.05";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
}

