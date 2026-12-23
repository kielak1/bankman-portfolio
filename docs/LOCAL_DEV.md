# Shared local Bankman DEV on Mac

`scripts/bankman-dev.sh` selects one existing checkout at a time and serves it
at `http://127.0.0.1:5173`. It supports `start codex|opencode`, `stop`,
`status`, and `switch codex|opencode`. It does not copy application files,
merge branches, run AI, install dependencies, or change either checkout.

Run it on the Mac Studio, not inside the OpenCode VM. Configure the two
existing checkout paths in the shell; each checkout must be readable on the
Mac and on the intended branch:

```sh
export BANKMAN_CODEX_DIR="/path/to/existing/codex-checkout"
export BANKMAN_OPENCODE_DIR="/path/to/existing/opencode-checkout"
```

Install project dependencies once in each checkout, using its pinned Node/npm
versions (`.nvmrc` and `package.json`):

```sh
(cd "$BANKMAN_CODEX_DIR" && npm ci)
(cd "$BANKMAN_OPENCODE_DIR" && npm ci)
```

Then start or switch versions:

```sh
"$HOME/.local/bin/bankman-dev" start codex
"$HOME/.local/bin/bankman-dev" switch opencode
"$HOME/.local/bin/bankman-dev" status
"$HOME/.local/bin/bankman-dev" stop
```

The script binds only to `127.0.0.1:5173`. Before starting it checks that the
port is free. Before stopping it verifies the saved PID, Vite command, working
directory, and listener ownership. An untracked or ambiguous listener is never
killed or replaced. Runtime state and logs are kept under
`~/Library/Caches/bankman-dev`.

## Environment limitation and Mac-side test

The OpenCode checkout used for this change is in the `lai-agent` Lima guest on
its own ext4 filesystem, not a Mac-mounted directory. This guest has no Node,
npm, or `limactl`, and no Mac checkout path was available here. Therefore this
change does not configure Lima, create a mount, or claim that both variants
were exercised. The Mac owner must first confirm that both existing checkouts
are visible from the Mac; do not point the script at an inaccessible guest
path.

After this branch has been pushed, install only the helper script on the Mac
(no Bankman source files are copied). Replace the two paths with the actual
existing checkout locations:

```sh
mkdir -p "$HOME/.local/bin"
curl --fail --silent --show-error \
  https://raw.githubusercontent.com/kielak1/bankman-portfolio/lai/development/scripts/bankman-dev.sh \
  -o "$HOME/.local/bin/bankman-dev"
chmod 700 "$HOME/.local/bin/bankman-dev"
export BANKMAN_CODEX_DIR="/actual/path/to/codex-checkout"
export BANKMAN_OPENCODE_DIR="/actual/path/to/opencode-checkout"
(cd "$BANKMAN_CODEX_DIR" && npm ci)
(cd "$BANKMAN_OPENCODE_DIR" && npm ci)
"$HOME/.local/bin/bankman-dev" start codex
curl --fail --silent http://127.0.0.1:5173/ | grep -F '<title>Bankman – IT Arcade Game</title>'
"$HOME/.local/bin/bankman-dev" switch opencode
curl --fail --silent http://127.0.0.1:5173/ | grep -F '<title>Bankman – IT Arcade Game</title>'
"$HOME/.local/bin/bankman-dev" status
"$HOME/.local/bin/bankman-dev" stop
```

If either checkout is not visible on the Mac, stop here and report that
limitation; do not copy its source, alter Lima configuration, or start a second
server on the endpoint.
