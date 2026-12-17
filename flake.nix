{
    inputs =
        {
            nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11" ;
            personal.url = "github:AFnRFCb7/3c8d48f9-0cbe-459d-83c6-3b054994bd84" ;
        } ;
    outputs =
        { nixpkgs , self , personal } :
            let
                check =
                    system : runNixosTest : { pass } :
                        runNixosTest
                            {
                                name = "personal-machine" ;
                                nodes.client = { ... } : { } ;
                                testScript =
                                    if pass then
                                        ''
                                            client.wait_for_unit("multi-user.target")
                                        ''
                                    else
                                        ''
                                            assert False, "Intentional test failure"
                                        '' ;
                            } ;
                checks =
                    system : runNixosTest :
                        {
                            easy = check system runNixosTest { pass = true ; } ;
                        } ;
                implementation = implementation-lambda "x86_64-linux" ;
                implementation-lambda =
                    system :
                        let
                            configuration =
                                hardware-configurations :
                                    nixpkgs.lib.nixosSystem
                                        {
                                            inherit system ;
                                            modules =
                                                builtins.concatLists
                                                    [
                                                        [
                                                            ( personal.lib { } ).implementation
                                                            (
                                                                { ... } :
                                                                    {
                                                                        system.stateVersion = "24.11" ;
                                                                    }
                                                            )
                                                        ]
                                                        hardware-configurations
                                                    ] ;
                                        } ;
                            in
                                {
                                    nixosConfigurations =
                                        {
                                            personal-laptop = configuration [ ./hardware-configuration/laptop.nix ./proprietary/laptop.nix ] ;
                                            personal-virtual-machine = configuration [ ./hardware-configuration/virtual-machine.nix ./proprietary/virtual-machine.nix ] ;
                                        } ;
                                    checks.${ system } =
                                        let
                                            generator =
                                                index :
                                                    let
                                                        element = builtins.elemAt list index ;
                                                        in
                                                            {
                                                                name = "check-${ builtins.toString index }" ;
                                                                value = element ;
                                                            } ;
                                            list =
                                                let
                                                    pkgs = import nixpkgs { inherit system ; } ;
                                                    in checks system pkgs.testers.runNixOSTest ;
                                            in builtins.listToAttrs ( builtins.genList generator ( builtins.length list ) ) ;
                                } ;
                in
                    {
                        lib =
                            { ... } :
                                {
                                    check = check ;
                                    checks = checks ;
                                    implementation = implementation ;
                                } ;
                            nixosConfigurations = implementation.nixosConfigurations ;
                    } ;
}