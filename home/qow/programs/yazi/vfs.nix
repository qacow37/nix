{config, ...}:
{
    programs.yazi.vfs = {
        sftp = {
            backup = {
                host = "192.168.178.168";
                port = 22;
                user = "qow";
                key_file = "${config.home.homeDirectory}/.ssh/id_ed25519";
            };
        };
    };
}
