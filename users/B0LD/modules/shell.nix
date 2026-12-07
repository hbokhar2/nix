{ config, pkgs, ... }: {

	home.packages = [
		pkgs.kitty
	];

	programs = {
		zsh = {
			enable = true;
			enableCompletion = true;
			autosuggestion.enable = true;
			syntaxHighlighting.enable = true;
			defaultKeymap = "viins";

			shellAliases = {
				nixEdit = ''sudo -E nvim /etc/nixos -c "cd /etc/nixos"'';

				update = "sudo nix flake update --flake path:/etc/nixos";
				rebuild = "sudo nixos-rebuild switch --flake /etc/nixos/#Kaguya";
			};

			history = {
				size = 10000;
				path = "${config.home.homeDirectory}/.zsh_history";
				ignoreAllDups = true;
			};

			initContent = ''
				fastfetch
				stty erase '^?'
				bindkey -v "$(printf '\x7f')" backward-delete-char

				if [[ -f "$HOME/.cache/wal/colors.sh" ]]; then
					source "$HOME/.cache/wal/colors.sh"
				fi

				set_prompt() {
					if [[ -n "$IN_NIX_SHELL" ]]; then
						nix_shell="(nix-dev) "
					else
						nix_shell=""
					fi

					PROMPT="%F{''${color4}}''${nix_shell}%n@%m%f:%F{''${color6}}%~%f > "
				}

				autoload -Uz add-zsh-hook
				add-zsh-hook precmd set_prompt
			'';
		};

		fastfetch = {
			enable = true;

			settings = {
				logo = {
					source = "nixos_medium";
				};

				modules = [ "break"
				{
					type = "cpu";
					key = "╭─";
					format = "{1}";
					keyColor = "#B0B0B0";
				}

				{
					type = "gpu";
					key = "├─";
					format = "{2}";
					keyColor = "#B0B0B0";
				}

				{
					type = "memory";
					key = "├─";
					keyColor = "#B0B0B0";
				}

				{
					type = "swap";
					key = "╰─󰯍 ";
					keyColor = "#B0B0B0";
				}

				"break"

				{
					type = "shell";
					key = "╭─";
					keyColor = "#B0B0B0";
				}

				{
					type = "terminal";
					key = "├─";
					keyColor = "#B0B0B0";
				}

				{
					type = "packages";
					key = "├─󰙵 ";
					keyColor = "#B0B0B0";
				}

				{
					type = "de";
					key = "├─󰋹";
					keyColor = "#B0B0B0";
				}

				{
					type = "wm";
					key = "╰─󰍹";
					keyColor = "#B0B0B0";
				}

				"break"

				{ type = "title"; key = "╭─";
					format = "{1}@{2}";
					keyColor = "#B0B0B0";
				}

				{
					type = "os";
					key = "├─󰣇";
					keyColor = "#B0B0B0";
				}

				{
					type = "command";
					key = "├─";
					text = "sh ~/.config/fastfetch/os_age.sh";
					keyColor = "#B0B0B0";
				}

				{
					type = "kernel";
					key = "╰─";
					format = "{1} {2}";
					keyColor = "#B0B0B0";
				}

				"break"

				{
					type = "colors";
				}

				];

			};

		};

	};

}
