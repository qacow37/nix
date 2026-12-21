{lib, pkgs, ...}:
{
	xdg.portal = {
        enable = true;

		# mkForce because we dont want to install
		# Gnome Portal because of `niri-flake`
		extraPortals = lib.mkForce (with pkgs; [
            #
            # ToDo:
            # Fix Individual Window Screencasting
            #
            xdg-desktop-portal-wlr

            xdg-desktop-portal-termfilechooser
		]);

		config = {
			common = {
                "org.freedesktop.impl.portal.FileChooser" = ["termfilechooser"];
                "org.freedesktop.impl.portal.Screenshot" = ["wlr"];
                "org.freedesktop.impl.portal.ScreenCast" = ["wlr"];
			};
		};
	};
}
