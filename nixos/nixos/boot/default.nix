{
	imports = [
		./binfmt.nix
		./kernelPackages.nix
		./loader.nix
	];
    boot = {
        kernelParams = [
            "loglevel=4"
        ];
    };
}
