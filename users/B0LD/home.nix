{config, pkgs, ...}: {

	programs.home-manager.enable = true;
	
	imports = [
		./modules/drives.nix
		./modules/desktop_ui.nix
		./modules/shell.nix
		./modules/apps.nix
	];

	home.stateVersion = "26.05"; 

	home.username = "B0LD";
	home.homeDirectory = "/home/B0LD";

	home.file.".local/share/hypr/stubs".source = "${pkgs.hyprland}/share/hypr/stubs";

	home.sessionVariables = {
		XCURSOR_SIZE = "24";
		HYPRCURSOR_SIZE = "24";
		LIBVA_DRIVER_NAME = "nvidia";
		__GLX_VENDOR_LIBRARY_NAME = "nvidia";
		NVD_BACKEND = "direct";
		QT_QPA_PLATFORM = "wayland";
		QT_WAYLAND_FORCE_DPI = "physical";
		ELECTRON_OZONE_PLATFORM_HINT = "wayland";
	};

}
