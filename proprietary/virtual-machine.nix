{ ... } :
    {
        virtualisation.vmVariant.virtualisation =
            {
                sharedDirectories."secrets" =
                    {
                        source = builtins.getEnv "VIRTUAL_MACHINE_SECRETS_DIRECTORY" ;
                        target = "/run/secrets" ;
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