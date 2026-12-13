{ config, pkgs, lib, ... }: {

	console = {
		earlySetup = lib.mkForce true;
		font = lib.mkForce "${pkgs.terminus_font}/share/consolefonts/ter-u32n.psf.gz";
		packages = with pkgs; [ terminus_font ];
	};

	boot = {
		loader = {
			grub = {
				enable = true;
				efiSupport = true;
				efiInstallAsRemovable = true;
				device = "nodev";
				useOSProber = true;
			};
			efi.efiSysMountPoint = "/boot";
		};

		supportedFilesystems = [ "ntfs" ];
		kernelPackages = pkgs.linuxPackages_latest;
		kernelParams = [
			"video=DP-4:5120x1440@240"
		];
	};

	networking = {
		hostName = "Kaguya";
		networkmanager.enable = true;
	};

	time.timeZone = "America/Phoenix";

	programs.zsh.enable = true;

	services = {
		printing = {
			enable = true;
			browsed.enable = true;
			drivers = with pkgs; [
				epson-escpr2
				epson-escpr
				gutenprint
				gutenprintBin
			];
		};

  		teamviewer.enable = true;

		avahi = {
			enable = true;
			nssmdns4 = true;
			openFirewall = true;
			publish = {
				enable = true;
				userServices = true;
			};
		};

		udisks2.enable = true;

		pipewire = {
			enable = true;
			pulse.enable = true;
			alsa.enable = true;
			jack.enable = true;
		};

		resolved.enable = true;
	};

	environment.systemPackages = with pkgs; [
		hyprpolkitagent
	];

	users.defaultUserShell = pkgs.zsh;

	users.users.B0LD = {
		isNormalUser = true;
		extraGroups = [ "wheel" "networkmanager" ];
		packages = [ ];
	};

}
