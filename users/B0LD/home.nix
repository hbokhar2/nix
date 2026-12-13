{config, pkgs, ...}: {

	programs.home-manager.enable = true;
	
	imports = [
		./modules/drives.nix
		./modules/desktop_ui.nix
		./modules/shell.nix
		./modules/apps.nix
	];

	home = {
		stateVersion = "26.05";

		username = "B0LD";
		homeDirectory = "/home/B0LD";

		sessionVariables = {
			IBADAH = "/home/B0LD/Projects/Ibadah/Source";
		};
	};
}
