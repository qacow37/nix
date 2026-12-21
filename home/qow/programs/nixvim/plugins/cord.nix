{
    programs.nixvim.plugins.cord = {
        enable = true;
        settings = {
            editor = {
                client = "neovim";
                tooltip = "The Only Superior Text Editor";
                icon = null;
            };
            display = {
                theme = "minecraft";
                flavor = "dark";
                view = "auto";
                swap_fields = false;
                swap_icons = false;
            };
            timestamp = {
                enabled = true;
                reset_on_idle = false;
                reset_on_change = false;
                shared = true;
            };
            idle = {
                enabled = false;
            };
        };
    };
}
