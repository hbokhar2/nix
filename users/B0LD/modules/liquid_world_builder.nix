{ pkgs, lib, ... }:
let
	version = "4.3.232";
	channel = "Beta";
	channelLower = lib.toLower channel;

	lwb-unwrapped = pkgs.appimageTools.wrapType2 {
		pname = "liquid-world-builder";
		inherit version;
		src = pkgs.fetchurl {
			url = "https://downloads.liquidworldbuilder.com/releases/${channelLower}/Liquid-World-Builder-${channel}-${version}.AppImage";
			hash = "sha256-liEh2dZrDmMsKi4nnGMJ3tEn9FUA22+B6AYenbpEwbc=";
		};
	};

	ibadahDir = "/home/B0LD/Projects/Ibadah";
	licenseDir = "/home/B0LD/.secure/Bold_Trader.lwblicense";

	liquid-world-builder = pkgs.writeShellScriptBin "liquid-world-builder" ''
	exec ${pkgs.bubblewrap}/bin/bwrap \
		     --unshare-user \
		     --uid 1000 \
		     --gid 1000 \
		     --ro-bind ${licenseDir} ${licenseDir} \
		     --ro-bind /nix /nix \
		     --ro-bind /etc /etc \
		     --ro-bind /run/current-system /run/current-system \
		     --ro-bind /lib64 /lib64 \
		     --symlink /run/current-system/sw/bin /bin \
		     --symlink /run/current-system/sw /usr \
		     --dev /dev \
		     --dev-bind /dev/dri /dev/dri \
		     --dev-bind /dev/shm /dev/shm \
		     --proc /proc \
		     --tmpfs /tmp \
		     --tmpfs $HOME \
		     --bind ${ibadahDir} ${ibadahDir} \
		     --bind /run/user/1000 /run/user/1000 \
		     --bind /run/dbus /run/dbus \
		     --unshare-net \
		     --setenv WAYLAND_DISPLAY "$WAYLAND_DISPLAY" \
		     --setenv XDG_RUNTIME_DIR /run/user/1000 \
		     ${lwb-unwrapped}/bin/liquid-world-builder "$@"
		     '';
in
{
	home.packages = [ liquid-world-builder ];

	xdg.desktopEntries."liquid-world-builder" = {
		name = "Liquid World Builder";
		exec = "liquid-world-builder %U";
		terminal = false;
		categories = [ "Game" "Development" ];
	};
}
