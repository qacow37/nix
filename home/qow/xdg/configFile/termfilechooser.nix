{lib, pkgs, config, ...}:
{
    xdg.configFile.termfilechooser = {
        text = ''
            [filechooser]
            cmd=${pkgs.xdg-desktop-portal-termfilechooser}/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh
            env=TERMCMD='${lib.getExe config.programs.kitty.package}'
            create_help_file=0
            default_dir=${config.home.homeDirectory}
            open_mode=suggested
            save_mode=suggested
        '';
        force = true;
        enable = true;
        target = "xdg-desktop-portal-termfilechooser/config";
    };
}
