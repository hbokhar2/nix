{config, pkgs, ...}: {

	services = {
		xserver.enable = true;

		greetd = {
			enable = true;

			settings = {
				default_session = {
					command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd start-hyprland";
					user = "B0LD";
				};
			};
		};

		gvfs.enable = true;
		tumbler.enable = true;
	};

	programs = {
		hyprland = {
			enable = true;
			xwayland.enable = true;
		};

		thunar = {
			enable = true;
		};
	};

	fonts.packages = [
		pkgs.jetbrains-mono
		pkgs.nerd-fonts.jetbrains-mono
	];

}
