{ lib , ... } :
    {
        boot.loader.grub =
            {
                devices = [ "/dev/vda" ] ;
                enable = true ;
            } ;
        fileSystems =
            {
                "/" =
                    {
                        device = "/dev/disk/by-label/nixos" ;
                        fsType = "ext4" ;
                    } ;
                "/boot" =
                    {
                        device = "/dev/disk/by-label/ESP" ;
                        fsType = "vfat" ;
                    } ;
            } ;
        networking.useDHCP = lib.mkDefault true ;
    }