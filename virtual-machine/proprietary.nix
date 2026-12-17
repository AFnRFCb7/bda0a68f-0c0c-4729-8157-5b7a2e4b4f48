{ config , pkgs , ... } :
    {
#        systemd.services.apply-personal-password =
#            {
#                after = [ "mnt-secrets.mount" ] ;
#                before = [ "sshd.service" ] ;
#                serviceConfig =
#                    {
#                        ExecStart =
#                            let
#                                application =
#                                    pkgs.writeShellApplication
#                                        {
#                                            name = "apply-personal-password" ;
#                                            runtimeInputs = [ pkgs.coreutils pkgs.shadow ] ;
#                                            text =
#                                                ''
#                                                    hash="$( cat ${config.secrets.files.password} )"
#                                                    test -n "$hash"
#                                                    printf '%s:%s\n' '${config.personal.name}' "$hash" | chpasswd --encrypted
#                                                '' ;
#                                        } ;
#                                in "${ application }/bin/apply-personal-password" ;
#                        Type = "oneshot" ;
#                    } ;
#                requires = [ "mnt-secrets.mount" ] ;
#                wantedBy = [ "multi-user.target" ] ;
#            } ;
        virtualisation.vmVariant.virtualisation =
            {
                sharedDirectories."secrets" =
                    {
                        source = builtins.getEnv "VIRTUAL_MACHINE_SECRETS_DIRECTORY" ;
                        target = "/var/lib/secrets" ;
                        securityModel = "none" ;
                    } ;
                forwardPorts =
                    [
                        {
                            from = "host" ;
                            host.port = 2222 ;
                            guest.port = 22 ;
                        }
                    ] ;
            } ;
    }