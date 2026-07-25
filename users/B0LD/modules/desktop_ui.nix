{ config, pkgs, ... }: {

	catppuccin = {
		enable = true;
		flavor = "mocha";
		accent = "lavender";

		gtk = {
			icon.enable = true;
		};
	};

	gtk = {
		enable = true;
  		gtk3.extraConfig = {
    			gtk-application-prefer-dark-theme = true;
  		};
  		gtk4.extraConfig = {
    			gtk-application-prefer-dark-theme = true;
  		};
	};

	home.packages = with pkgs; [
		hyprpaper
		fuzzel
		waybar
		hyprpicker
		imv
	];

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
