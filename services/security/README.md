# Privileged runtime

Mise always runs as `mac`. `daemon:install` is the explicit
administrative boundary: review the checkout and selected tools before invoking
it. Its elevated deployment script copies selected binaries as root-owned regular
files and privileged task helpers beneath `/usr/local/libexec/mac-server`. Root
daemons do not follow executable links into a user's tool installation or run Mise.
Unprivileged Pitchfork jobs run their scripts from the checkout as their configured
service account; those jobs cannot perform root operations through that path.

Protected paths reject symlinks, unsafe ownership, writable parent chains and
extended ACLs. Private work/credentials have root-only ancestors. Deployment
replaces individual files through adjacent temporary files; it is not an atomic
all-runtime upgrade. Failure never activates the new boot configuration.

Fnox is restricted to the fixed age provider/key-file path, service profiles,
and exact secret-name allowlists. Hooks, executable providers, imports, global
defaults and environment-control variables are rejected. A clean root launcher
resolves one explicit profile, then its fixed child drops to the service UID,
preserving only named secret variables. The shared `ADMIN_PASSWORD` is age
encrypted in `fnox.toml` and mapped to Grafana's `GF_SECURITY_ADMIN_PASSWORD`.
The one-time Forgejo user setup passes it through Forgejo's `--password` argument,
which briefly exposes it in the process list; Forgejo provides no stdin or
password-file option. Rotate it with `mise run secrets:rotate-admin`, commit the
updated `fnox.toml`, then rerun setup to sync Forgejo and restart Grafana. The task
encrypts to the configured recipients and does not change the age identity. Keep
sudo's normal env_reset policy.

Setup uses the same password only for Forgejo's loopback API to register the
local SSH public key and create the two private Git repositories. Curl reads it
from a mode-600 temporary config that is removed when the task exits.

Service users limit the impact of a compromised application. Forgejo owns its
data; the monitoring account does not need write access to it or your personal
credentials. Homebrew app binaries and user service configurations are opened
only after dropping privileges. Existing legacy accounts/data are not deleted.

Root captures protected backup sources, then Restic runs as `mac` against iCloud.
The per-operation handoff intentionally gives the host owner access to captured
data and the repository password, not the age identity or other service profiles.
Do not treat the personal `mac` account as an untrusted tenant. Success metrics
are written after dropping to the collector account, not by opening group-writable
collector paths as root. No ciphertext mirror or courier is involved.

Pitchfork's root boot job uses the protected binary, `/var/empty`,
`XDG_CONFIG_HOME=/etc` and disabled implicit supervisor startup. Activation rejects
unknown supervisor states and stops applications before supervisors. `--stage`
does not register/start jobs or configure logs.

Recovery compares all existing credentials before installing anything and never
replaces differing identities/passwords. Installation requires stopped server jobs,
an inspected root-private stage, new service destinations and an explicit new
bootstrap-preservation container. The verified stage is kept. Deployment, identity
mapping and actual erased-host recovery still require a separate real rehearsal.
Keep destination parents unchanged during installation: stop all application
writers and other user sessions before accepting a staged recovery.
