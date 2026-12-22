{config, ...}:
{
	imports = [
		./binds.nix
		./cursor.nix
		./layout.nix
		./outputs.nix
		./xwayland-satellite.nix
	];
	programs.niri.settings = {
        prefer-no-csd = true;

        input = {
            keyboard = {
                repeat-delay = 150;
                repeat-rate = 50;
            };
            power-key-handling = {
                enable = false;
            };
        };
		gestures.hot-corners = {
            bottom-left = false;
            bottom-right = false;
            top-left = false;
            top-right = false;
        };
		hotkey-overlay.skip-at-startup = true;
		recent-windows.enable = false;

		blur = {
			passes = 5;
			offset = 8;
			noise = 0.04;
			saturation = 0.75;
		};

		layer-rules = [
			{
				matches = [{namespace = "wpaperd.*";}];
				place-within-backdrop = true;
			}
		];
		window-rules = [
			{
				background-effect = {
					blur = true;
					xray = false;
				};
			}
			{
				geometry-corner-radius = let v = 20.0; in
				{
					bottom-left  = v;
					bottom-right = v;
					top-left     = v;
					top-right    = v;
				};
				clip-to-geometry = true;
			}

            # Lilith (NoNAND) Desktop Companion is still
            # buggy on niri with `xwayland-satellite` even
            # with the recent linux patches.
            # Specificly input passing through the large
            # window doesn't work. Seems the app is forgetting
            # to set x11 window shapes for pass through to work.
            #
            # Waiting for upstream patches on steam.
            #
            # {
            #     matches = [{app-id = "Lilith.x86_64";}];
            #     draw-border-with-background = false;
            #     background-effect = {
            #         xray = false;
            #         blur = false;
            #     };
            #     focus-ring.enable = false;
            #     shadow.enable = false;
            #     geometry-corner-radius = 0.0;
            #     open-maximized-to-edges = true;
            #     open-floating = true;
            # }
		];

		screenshot-path = "${config.xdg.userDirs.pictures}/screenshots/%m-%d:%H-%M-%S.png";
	};
}
