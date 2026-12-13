{ pkgs, lib, nixcord, ... }:
{
	imports = [
		./liquid_world_builder.nix
	];

	home.packages = with pkgs;
		[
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
			thunar
			libreoffice
			blender
			cider-2
			vlc
			hyprpicker
			brave
			imv
			unigine-heaven
			thunderbird
			bubblewrap
		];
}
