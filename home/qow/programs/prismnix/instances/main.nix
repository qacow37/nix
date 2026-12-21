{lib, pkgs, ...}:
{
	programs.prismnix.instances.main = {
        config = {
            java = {
                override = true;
                path = "${lib.getExe pkgs.zulu21}";
            };
            memory = {
                override = true;
                min = 1000;
                max = 4000;
            };
        };
		minecraft = {
			enable = true;
			version = "1.21.11";

			mod-loader = {
				enable = true;
				loader = "fabric";
			};
			allowed-symlinks.enable = true;

			mods = {
				fabric-api.enable = true;
                yacl.enable = true;
                malilib.enable = true;
                fabric-language-kotlin.enable = true;

				sound-controller = {
					enable = true;
					settings = {
                        enable = true;
						sounds = {
							"minecraft:entity.enderman.ambient" = 0.3;
							"minecraft:entity.enderman.death"   = 0.3;
							"minecraft:entity.enderman.hurt"    = 0.3;
							"minecraft:entity.enderman.scream"  = 0.3;
                            "minecraft:entity.minecart.inside"  = 0.3;
						};
					};
				};

                modmenu = {
                    enable = true;
                };
			};

			packages = with pkgs.prismnix; [
                # Performance
                sodium
                entityculling

                # Ambient
                particle-rain
                coolrain
                better-clouds

                # Utility
                minihud
                zoomify
                anti-tool-break
                freecam

                # Resourcepack
                default-dark-mode
                simple-grass-flowers
                enhanced-grass
                low-on-fire
                pacp
                noendflash
			];
		};
	};
}
