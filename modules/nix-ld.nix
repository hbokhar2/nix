{ pkgs, ... }: {
	programs.nix-ld.enable = true;
	programs.nix-ld.libraries = with pkgs; [
		stdenv.cc.cc
			zlib
			libGL
			glib
			libgcc
			curl
			openssl
			expat
			libxkbcommon
			alsa-lib
	];
}
