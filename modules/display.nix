{ config, pkgs, ... }: 
let
	astronaut = pkgs.sddm-astronaut.override {
		embeddedTheme = "hyprland_kath";
		themeConfig = {
			Background = "${../images/cream-anime-robot-UW.png}";
			FormPosition = "center";
			BackgroundMode = "fill";
			HourFormat = "HH:mm";
			DateFormat = "dddd, MMMM d";
			HeaderText = "Welcome";
		};
	};
in
{

	console = {
		earlySetup = true;
		font = "${pkgs.terminus_font}/share/consolefonts/ter-u32n.psf.gz";
		packages = with pkgs; [ terminus_font ];
	};

	services = {
		xserver.enable = true;

		displayManager.sddm = {
			enable = true;
			package = pkgs.kdePackages.sddm;
			wayland.enable = false;

			theme = "sddm-astronaut-theme";
			extraPackages = [ astronaut ] ++ (with pkgs.kdePackages; [
					qtmultimedia
					qtsvg
					qtvirtualkeyboard
			]);

			setupScript = ''
				${pkgs.xorg.xrandr}/bin/xrandr \
				--output DP-3 --off \
				--output DP-4 --auto --primary
			'';
		};

		gvfs.enable = true;
		tumbler.enable = true;
	};
	environment.systemPackages = [
		(pkgs.sddm-astronaut.override {
			 embeddedTheme = "hyprland_kath";
			 themeConfig = {
				 Background = "${../images/cream-anime-robot-UW.png}";
				 FormPosition = "center";
				 BackgroundMode = "fill";

				 HourFormat = "HH:mm";
				 DateFormat = "dddd, MMMM d";
				 HeaderText = "Welcome";
			 };
		 })
	];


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

