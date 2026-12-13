nixos:
    sudo nixos-rebuild -A "$HOSTNAME" switch --no-reexec --fallback

nixos-remote config host:
    #!/usr/bin/env bash

    eval $(ssh-agent);
    ssh-add -h {{ host }}

    nixos-rebuild -A {{ config }} switch --target-host {{ host }} --use-substitutes --no-reexec --ask-elevate-password

nixos-cloud:
    #!/usr/bin/env bash

    eval $(ssh-agent);

    nh os switch -f . "nixos.eggcarrier" --target-host root@eggcarrier --show-trace

home:
    nh home switch -f home.nix

refresh:
    lon update
