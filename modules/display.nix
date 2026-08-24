{config, pkgs, ...}: {

	services = {
		xserver.enable = true;

		displayManager.sddm = {
			enable = true;
			wayland.enable = true;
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
	};

	fonts.packages = [
		pkgs.jetbrains-mono
		pkgs.nerd-fonts.jetbrains-mono
		pkgs.times-newer-roman
	];

}
