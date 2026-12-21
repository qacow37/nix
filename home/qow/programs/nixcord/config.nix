{
    programs.nixcord.config = {
        plugins = {
            volumeBooster = {
                enable = true;
                multiplier = 2.5;
            };
        };
    };
}
