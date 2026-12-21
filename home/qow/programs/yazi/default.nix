{
	imports = [
        ./plugins
        ./keymap.nix
        ./vfs.nix
	];
	programs.yazi = {
		enable = true;
        enableBashIntegration = false;
        enableFishIntegration = false;
	};
}
