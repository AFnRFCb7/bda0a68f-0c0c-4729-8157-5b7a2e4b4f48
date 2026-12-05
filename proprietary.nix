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
                        "baseline-core" =
                            {
                                committer =
                                    {
                                        name = "Emory Merryman" ;
                                        email = "emory.merryman@gmail.com" ;
                                        ssh-command = ''"$SSH"/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new'' ;
                                    } ;
                                url = "git@github.com:AFnRFCb7/860cb71f-fd34-4d2e-8206-fcf28820adf9.git" ;
                            } ;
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
                                url = "git@github.com:AFnRFCb7/bda0a68f-0c0c-4729-8157-5b7a2e4b4f48.git" ;
                            } ;
                        "post-commit-core" =
                            {
                                committer =
                                    {
                                        name = "Emory Merryman" ;
                                        email = "emory.merryman@gmail.com" ;
                                        ssh-command = ''"$SSH"/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new'' ;
                                    } ;
                                url = "git@github.com:AFnRFCb7/289bcb4d-f7c3-40e2-a32a-97db83e6223a.git" ;
                            } ;
                        "preparation-core" =
                            {
                                committer =
                                    {
                                        name = "Emory Merryman" ;
                                        email = "emory.merryman@gmail.com" ;
                                        ssh-command = ''"$SSH"/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new'' ;
                                    } ;
                                url = "git@github.com:AFnRFCb7/9f5f4d30-b18c-46d3-922e-c7ed422ccfd5.git" ;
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
                        "scratch-core" =
                            {
                                committer =
                                    {
                                        name = "Emory Merryman" ;
                                        email = "emory.merryman@gmail.com" ;
                                        ssh-command = ''"$SSH"/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new'' ;
                                    } ;
                                url = "git@github.com:AFnRFCb7/7384b2f2-d29a-4b42-b170-14d044da05a8.git" ;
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
                        "sequential.core" =
                            {
                                committer =
                                    {
                                        name = "Emory Merryman" ;
                                        email = "emory.merryman@gmail.com" ;
                                        ssh-command = ''"$SSH"/bin/ssh -i ${ config.secrets.files.dot-ssh.github } -o StrictHostKeyChecking=accept-new'' ;
                                    } ;
                                url = "git@github.com:AFnRFCb7/404a4e0b-3126-4dcc-a59b-5590bc5917f6.git" ;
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
                                baseline = "!${ config.git-utilities.baseline { remote = "origin" ; scratch = "scratch/" ; target = "main" ; } }/bin/baseline" ;
                                post-commit = "${ config.git-utilities.post-commit { remote = "origin" ; sleep = 1 ; } }/bin/post-commit" ;
                                preparation = "!${ config.git-utilities.preparation { remote = "origin" ; preparation = "preparation/" ; scratch = "scratch/" ; target = "main" ; } }/bin/preparation" ;
                                scratch = "!${ config.git-utilities.scratch { remote = "origin" ; target = "main" ; } }/bin/scratch" ;
                                in
                                    {
                                        "baseline-core" =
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
                                                remotes.origin = "git@github.com:AFnRFCb7/860cb71f-fd34-4d2e-8206-fcf28820adf9.git" ;
                                            } ;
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
                                        "post-commit-core" =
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
                                                remotes.origin = "git@github.com:AFnRFCb7/289bcb4d-f7c3-40e2-a32a-97db83e6223a.git" ;
                                            } ;
                                        "preparation-core" =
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
                                                remotes.origin = "git@github.com:AFnRFCb7/9f5f4d30-b18c-46d3-922e-c7ed422ccfd5.git" ;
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
                                                    let
                                                        rebuild-test =
                                                            let
                                                                application =
                                                                    pkgs.writeShellApplication
                                                                        {
                                                                            name = "rebuild-test" ;
                                                                            runtimeInputs = [ pkgs.coreutils pkgs.git pkgs.mkpasswd pkgs.nixos-rebuild ] ;
                                                                            text =
                                                                                ''
                                                                                    : "${ "$" }{USER:?USER must be exported}"
                                                                                    CLEAN="$( git status --porcelain )"
                                                                                    if [[ -n "$CLEAN" ]]
                                                                                    then
                                                                                        echo not clean >&2
                                                                                        exit 9
                                                                                    else
                                                                                        if [[ ! -f ./password ]]
                                                                                        then
                                                                                            echo missing password >&2
                                                                                            exit 9
                                                                                        fi
                                                                                        PASSWORD="$( cat ./password )"
                                                                                        sudo mkdir --parents /mnt/secrets/dot-ssh
                                                                                        sudo chown "$USER":"$(id -gn)" /mnt/secrets
                                                                                        sudo chown "$USER":"$(id -gn)" /mnt/secrets/dot-ssh
                                                                                        umask 077
                                                                                        hash="$(mkpasswd "$PASSWORD")"
                                                                                        printf '%s\n' "$hash" > /mnt/secrets/password
                                                                                        printf '%s:%s\n' "$USER" "$hash" | sudo chpasswd --encrypted
                                                                                        unset PASSWORD hash
                                                                                        if [[ ! -f ./identity ]]
                                                                                        then
                                                                                            echo missing identity >&2
                                                                                            exit 9
                                                                                        fi
                                                                                        install -D -m 0400 ./identity /mnt/secrets/dot-ssh/github
                                                                                        install -D -m 0400 ./identity /mnt/secrets/dot-ssh/mobile
                                                                                        WORK_DIR="$( mktemp --directory )"
                                                                                        trap 'rm --recursive --force "$WORK_DIR"' EXIT
                                                                                        git clone git@github.com:AFnRFCb7/bda0a68f-0c0c-4729-8157-5b7a2e4b4f48.git "$WORK_DIR"
                                                                                        sudo ${ pkgs.nixos-rebuild }/bin/nixos-rebuild test --flake "$WORK_DIR#laptop"
                                                                                    fi
                                                                                '' ;
                                                                        } ;
                                                                in "!${ application }/bin/rebuild-test" ;
                                                        rebuild-virtual-machine =
                                                            let
                                                                application =
                                                                    pkgs.writeShellApplication
                                                                        {
                                                                            name = "rebuild-virtual-machine" ;
                                                                            runtimeInputs = [ pkgs.coreutils pkgs.git pkgs.mkpasswd pkgs.nixos-rebuild ] ;
                                                                            text =
                                                                                ''
                                                                                    CLEAN="$( git status --porcelain )"
                                                                                    if [[ -n "$CLEAN" ]]
                                                                                    then
                                                                                        echo not clean >&2
                                                                                        exit 9
                                                                                    else
                                                                                        if [[ ! -f ./password ]]
                                                                                        then
                                                                                            echo does not have password >&2
                                                                                            exit 9
                                                                                        fi
                                                                                        PASSWORD="$( cat ./password )"
                                                                                        IDENTITY=./identity
                                                                                        if [[ ! -f "$IDENTITY" ]]
                                                                                        then
                                                                                            echo does not have identity >&2
                                                                                            exit 9
                                                                                        fi
                                                                                        VIRTUAL_MACHINE_SECRETS_DIRECTORY="$(mktemp --directory)"
                                                                                        chmod 0700 "$VIRTUAL_MACHINE_SECRETS_DIRECTORY"
                                                                                        export VIRTUAL_MACHINE_SECRETS_DIRECTORY
                                                                                        mkpasswd "$PASSWORD" > "$VIRTUAL_MACHINE_SECRETS_DIRECTORY/password"
                                                                                        chmod 0400 "$VIRTUAL_MACHINE_SECRETS_DIRECTORY/password"
                                                                                        mkdir --parents "$VIRTUAL_MACHINE_SECRETS_DIRECTORY/dot-ssh"
                                                                                        cat "$IDENTITY" > "$VIRTUAL_MACHINE_SECRETS_DIRECTORY/dot-ssh/github"
                                                                                        chmod 0400 "$VIRTUAL_MACHINE_SECRETS_DIRECTORY/dot-ssh/github"
                                                                                        cat "$IDENTITY" > "$VIRTUAL_MACHINE_SECRETS_DIRECTORY/dot-ssh/mobile"
                                                                                        chmod 0400 "$VIRTUAL_MACHINE_SECRETS_DIRECTORY/dot-ssh/mobile"
                                                                                        LOCAL="$( mktemp --directory )"
                                                                                        export LOCAL
                                                                                        trap 'rm --recursive --force "$VIRTUAL_MACHINE_SECRETS_DIRECTORY" "$LOCAL"' EXIT
                                                                                        cd "$LOCAL"
                                                                                        nixos-rebuild build-vm --impure --no-write-lock-file --refresh --flake 'git+ssh://git@github.com/AFnRFCb7/bda0a68f-0c0c-4729-8157-5b7a2e4b4f48.git#virtual-machine'
                                                                                        ./result/bin/run-nixos-vm
                                                                                    fi
                                                                                '' ;
                                                                        } ;
                                                                in "!${ application }/bin/rebuild-virtual-machine" ;
                                                        in
                                                            {
                                                                "alias.baseline" = baseline ;
                                                                "alias.nix" = "!${ pkgs.nix }/bin/nix" ;
                                                                "alias.nixos-rebuild" = "!${ pkgs.nixos-rebuild }/bin/nixos-rebuild" ;
                                                                "alias.rebuild-test" = rebuild-test ;
                                                                "alias.rebuild-virtual-machine" = rebuild-virtual-machine ;
                                                                "alias.preparation" = preparation ;
                                                                "alias.scratch" = scratch ;
                                                                "core.sshCommand" = "${ pkgs.openssh }/bin/ssh -i ${ config.secrets.files.dot-ssh.mobile } -o Port=8022 -o StrictHostKeyChecking=accept-new -o HostName=192.168.1.192 -o HostKeyAlias=mobile" ;
                                                                "user.email" = config.personal.email ;
                                                                "user.name" = config.personal.description ;
                                                            } ;
                                                hooks =
                                                    {
                                                        "post-commit" = post-commit ;
                                                    } ;
                                                remotes.origin = "mobile:private" ;
                                            } ;
                                        "scratch-core" =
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
                                                remotes.origin = "git@github.com:AFnRFCb7/7384b2f2-d29a-4b42-b170-14d044da05a8.git" ;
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
                                        "sequential-core" =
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
                                                remotes.origin = "git@github.com:AFnRFCb7/404a4e0b-3126-4dcc-a59b-5590bc5917f6.git" ;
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