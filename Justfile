nixos:
    nh os switch -f . "nixos.$HOSTNAME" --show-trace

nixos-cloud:
    #!/usr/bin/env bash

    eval $(ssh-agent);

    nh os switch -f . "nixos.eggcarrier" --target-host root@eggcarrier --show-trace

home:
    nh home switch -f . "home.$HOSTNAME"

refresh:
    lon update

nixos-anywhere:
    nh os switch -f . "nixos.$HOSTNAME"
