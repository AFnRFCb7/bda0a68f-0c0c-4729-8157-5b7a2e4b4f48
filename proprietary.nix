{ config , pkgs , ... } :
    {
        config =
            {
                personal =
                    {
                        description = "Emory Merryman" ;
                        email = "emory.merryman@gmail.com" ;
                        name = "emory" ;
                    } ;
                promoter.polling =
                    {
                        "git-utilities-core" =
                            {
                                committer =
                                    {
                                        name = "Emory Merryman" ;
                                        email = "emory.merryman@gmail.com" ;
                                        ssh-command = ''"$SSH"/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new'' ;
                                    } ;
                                url = "git@github.com:AFnRFCb7/ec2f1b01-983c-4310-b07a-e9c394a8f489.git" ;
                            } ;
                        "personal.core" =
                            {
                                committer =
                                    {
                                        name = "Emory Merryman" ;
                                        email = "emory.merryman@gmail.com" ;
                                        ssh-command = ''"$SSH"/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new'' ;
                                    } ;
                                url = "git@github.com:AFnRFCb7/3c8d48f9-0cbe-459d-83c6-3b054994bd84.git" ;
                            } ;
                        "personal.machine" =
                            {
                                committer =
                                    {
                                        name = "Emory Merryman" ;
                                        email = "emory.merryman@gmail.com" ;
                                        ssh-command = ''"$SSH"/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new'' ;
                                    } ;
                                url = "git@github.com:AFnRFCb7/1bee96a9-a46e-49b6-b2f4-3a81676015ce.git" ;
                            } ;
                        "promoter.core" =
                            {
                                committer =
                                    {
                                        name = "Emory Merryman" ;
                                        email = "emory.merryman@gmail.com" ;
                                        ssh-command = ''"$SSH"/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new'' ;
                                    } ;
                                url = "git@github.com:AFnRFCb7/5ed1b239-ef69-406b-a793-03d07826b6a5.git" ;
                            } ;
                        "secrets.core" =
                            {
                                committer =
                                    {
                                        name = "Emory Merryman" ;
                                        email = "emory.merryman@gmail.com" ;
                                        ssh-command = ''"$SSH"/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new'' ;
                                    } ;
                                url = "git@github.com:AFnRFCb7/c7e8394b-2e6c-4a06-ac5f-2ca8ac045851.git" ;
                            } ;
                        "studio.core" =
                            {
                                committer =
                                    {
                                        name = "Emory Merryman" ;
                                        email = "emory.merryman@gmail.com" ;
                                        ssh-command = ''"$SSH"/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new'' ;
                                    } ;
                                url = "git@github.com:AFnRFCb7/de0eafcd-800f-49c4-a867-19bf29a43f9a.git" ;
                            } ;
                    } ;
                secrets.files =
                    {
                        dot-ssh =
                            {
                                github = "/mnt/secrets/dot-ssh/github" ;
                                mobile = "/mnt/secrets/dot-ssh/mobile" ;
                            } ;
                        password = "/mnt/secrets/password" ;
                    } ;
                studio =
                    {
                        directory = "/tmp/studio" ;
                        repository =
                            let
                                baseline = "!${ config.git-utilities.baseline { main = "main" ; remote = "origin" ; scratch = "scratch/" ; } }/bin/baseline" ;
                                post-commit = "${ config.git-utilities.post-commit { remote = "origin" ; sleep = 1 ; } }/bin/post-commit" ;
                                preparation = "!${ config.git-utilities.preparation { main = "main" ; remote = "origin" ; preparation = "preparation/" ; } }/bin/preparation" ;
                                scratch = "!${ config.git-utilities.scratch { remote = "origin" ; target = "main" ; } }/bin/scratch" ;
                                in
                                    {
                                        "git-utilities-core" =
                                            {
                                                configs =
                                                    {
                                                        "alias.baseline" = baseline ;
                                                        "alias.preparation" = preparation ;
                                                        "alias.scratch" = scratch ;
                                                        "core.sshCommand" = "${ pkgs.openssh }/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new" ;
                                                        "user.email" = config.personal.email ;
                                                        "user.name" = config.personal.description ;
                                                    } ;
                                                hooks =
                                                    {
                                                        "post-commit" = post-commit ;
                                                    } ;
                                                remotes.origin = "git@github.com:AFnRFCb7/ec2f1b01-983c-4310-b07a-e9c394a8f489.git" ;
                                            } ;
                                        "personal-core" =
                                            {
                                                configs =
                                                    {
                                                        "alias.baseline" = baseline ;
                                                        "alias.preparation" = preparation ;
                                                        "alias.scratch" = scratch ;
                                                        "core.sshCommand" = "${ pkgs.openssh }/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new" ;
                                                        "user.email" = config.personal.email ;
                                                        "user.name" = config.personal.description ;
                                                    } ;
                                                hooks =
                                                    {
                                                        "post-commit" = post-commit ;
                                                    } ;
                                                remotes.origin = "git@github.com:AFnRFCb7/3c8d48f9-0cbe-459d-83c6-3b054994bd84.git" ;
                                            } ;
                                        "personal-machine" =
                                            {
                                                configs =
                                                    {
                                                        "alias.baseline" = baseline ;
                                                        "alias.nix" = "!${ pkgs.nix }/bin/nix" ;
                                                        "alias.nixos-rebuild" = "!${ pkgs.nixos-rebuild }/bin/nixos-rebuild" ;
                                                        "alias.preparation" = preparation ;
                                                        "alias.promote" = "!${ config.promoter.bin.poll }/bin/poll" ;
                                                        "alias.scratch" = scratch ;
                                                        "core.sshCommand" = "${ pkgs.openssh }/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new" ;
                                                        "user.email" = config.personal.email ;
                                                        "user.name" = config.personal.description ;
                                                    } ;
                                                hooks =
                                                    {
                                                        "post-commit" = post-commit ;
                                                    } ;
                                                remotes.origin = "git@github.com:AFnRFCb7/bda0a68f-0c0c-4729-8157-5b7a2e4b4f48.git" ;
                                            } ;
                                        "promoter-core" =
                                            {
                                                configs =
                                                    {
                                                        "alias.baseline" = baseline ;
                                                        "alias.preparation" = preparation ;
                                                        "alias.scratch" = scratch ;
                                                        "core.sshCommand" = "${ pkgs.openssh }/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new" ;
                                                        "user.email" = config.personal.email ;
                                                        "user.name" = config.personal.description ;
                                                    } ;
                                                hooks =
                                                    {
                                                        "post-commit" = post-commit ;
                                                    } ;
                                                remotes.origin = "git@github.com:AFnRFCb7/5ed1b239-ef69-406b-a793-03d07826b6a5.git" ;
                                            } ;
                                        "private" =
                                            {
                                                configs =
                                                    {
                                                        "alias.baseline" = baseline ;
                                                        "alias.nix" = "!${ pkgs.nix }/bin/nix" ;
                                                        "alias.nixos-rebuild" = "!${ pkgs.nixos-rebuild }/bin/nixos-rebuild" ;
                                                        "alias.preparation" = preparation ;
                                                        "alias.scratch" = scratch ;
                                                        "core.sshCommand" = "${ pkgs.openssh }/bin/ssh -i ${ config.secrets.files.dot-ssh.mobile } -o Port=8022 -o StrictHostKeyChecking=accept-new -o HostKey=192.168.1.192 -o HostKeyAlias=mobile" ;
                                                        "user.email" = config.personal.email ;
                                                        "user.name" = config.personal.description ;
                                                    } ;
                                                hooks =
                                                    {
                                                        "post-commit" = post-commit ;
                                                    } ;
                                                remotes.origin = "mobile:private" ;
                                            } ;
                                        "secrets-core" =
                                            {
                                                configs =
                                                    {
                                                        "alias.baseline" = baseline ;
                                                        "alias.preparation" = preparation ;
                                                        "alias.scratch" = scratch ;
                                                        "core.sshCommand" = "${ pkgs.openssh }/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new" ;
                                                        "user.email" = config.personal.email ;
                                                        "user.name" = config.personal.description ;
                                                    } ;
                                                hooks =
                                                    {
                                                        "post-commit" =  post-commit ;
                                                    } ;
                                                remotes.origin = "git@github.com:AFnRFCb7/c7e8394b-2e6c-4a06-ac5f-2ca8ac045851.git" ;
                                            } ;
                                        "studio-core" =
                                            {
                                                configs =
                                                    {
                                                        "alias.baseline" = baseline ;
                                                        "alias.preparation" = preparation ;
                                                        "alias.scratch" = scratch ;
                                                        "core.sshCommand" = "${ pkgs.openssh }/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new" ;
                                                        "user.email" = config.personal.email ;
                                                        "user.name" = config.personal.description ;
                                                    } ;
                                                hooks =
                                                    {
                                                        "post-commit" =  post-commit ;
                                                    } ;
                                                remotes.origin = "git@github.com:AFnRFCb7/de0eafcd-800f-49c4-a867-19bf29a43f9a.git" ;
                                            } ;
                            } ;
                    } ;
            } ;
    }