# node-ops

Operational helpers for validator fleets. Each script is standalone and prints what
it will do before doing it.

    ./node-status.sh 10.0.0.11

Every script reads a host argument and does not loop over hosts itself, so it drops
straight into a `for` or an Ansible ad-hoc call.

## Scripts

- `node-status.sh` reachability, metrics, unit and disk
- `rolling-restart.sh` serialised restart across hosts
- `node-logs.sh` bounded journal tail
- `key-check.sh` verify session keys before restart
