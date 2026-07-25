{pkgs, ...}: {

	environment.systemPackages = with pkgs; [
		wget
		curl
		file
		ripgrep
		less
		fzf
		bat
		unzip
		zip
		dosfstools
		btop
		gitFull
		openssh
		tmux
		neovim
		clang
		gcc
		gdb
		clang-tools
		cmake
		cmake-language-server
		gnumake
		python315
		pyright
		lua-language-server
		jdk21
	];

}
