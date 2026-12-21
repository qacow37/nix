{pkgs, ...}:
{
	imports = [
		./settings
	];
	programs.niri = {
		enable = true;
        package = pkgs.niri-unstable;
	};
}
