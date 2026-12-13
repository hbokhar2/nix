{ config, pkgs, ... }: {

	services.xserver.videoDrivers = [ "amdgpu" ];

	hardware = {
		graphics = {
			enable = true;
			enable32Bit = true;
			/*
			extraPackages32 = [
				pkgs.libxtst
			];*/
		};

		enableRedistributableFirmware = true;
		cpu.amd.updateMicrocode = true;

	};

	boot.initrd.kernelModules = [ "amdgpu" ];

	environment.systemPackages = [
		pkgs.vulkan-tools
	];

	powerManagement.cpuFreqGovernor = "performance";
}
