{ ... } :
    {
        boot.loader =
            {
                efi.canTouchEfiVariables = true ;
                systemd-boot.enable = true ;
            } ;
        personal.wifi =
            {
                "bigwhitemachine" =
                    {
                        psk = "fukdis1!123" ;
                    } ;
                "Starry08278" =
                    {
                        psk = "judipn0pax" ;
                    } ;
                "Galaxy A126AAA" =
                    {
                        psk = "yeyx1272" ;
                    } ;
            } ;
    }