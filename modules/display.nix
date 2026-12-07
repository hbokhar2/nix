{ config, pkgs, ... }: {

	console = {
		earlySetup = true;
		font = "${pkgs.terminus_font}/share/consolefonts/ter-u32n.psf.gz";
		packages = with pkgs; [ terminus_font ];
	};

	services = {
		xserver.enable = true;

		greetd = {
			enable = true;
			settings.default_session = {
				command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-session --asterisks --asterisks-char \"•\" --greeting \"Welcome B0LD\" --width 32 --container-padding 4 --cmd \"uwsm start hyprland.desktop\"";
				user = "greeter";
			};
		};

		gvfs.enable = true;
		tumbler.enable = true;
	};

	programs = {
		hyprland = {
			enable = true;
			xwayland.enable = true;
			withUWSM = true;
		};

		uwsm = {
			enable = true;
			waylandCompositors.hyprland = {
				prettyName = "Hyprland";
				comment = "Hyprland managed by UWSM";
				binPath = "/run/current-system/sw/bin/Hyprland";
			};
		};
	};

	fonts.packages = with pkgs; [
		terminus_font
		nerd-fonts.jetbrains-mono
		times-newer-roman
		cascadia-code
	];
			     }
