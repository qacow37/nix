{
	imports = [
        ./config.nix
        ./equibop.nix
    ];

	programs.nixcord = {
		enable = true;
	};
}
