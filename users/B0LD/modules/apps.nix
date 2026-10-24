{pkgs, ...}: {
	home.packages = with pkgs; [
		prismlauncher
		gamescope
		obs-studio
		gimp
		fastfetch
		keepassxc
		wallust
		pavucontrol
		protonup-qt
		tradingview
		hyprshot
		quickshell
		vesktop
		firefox
		selectdefaultapplication
		nautilus
		libreoffice
		blender
		cider-2
		vlc
		hyprpicker
		brave
		imv
	];
}
