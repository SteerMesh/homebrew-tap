# SteerMesh

> AI Agent Tooling Platform — define once, compile everywhere, share compute.

## Install

### Homebrew (macOS and Linux)

```bash
brew tap SteerMesh/tap
brew trust steermesh/tap
brew install steermesh/tap/mesh
mesh setup
```

Use the tap-qualified name `steermesh/tap/mesh` on both macOS and Linux. A bare `brew install mesh` resolves to an unrelated `mesh` cask; on Linux it fails with "This cask requires macOS".

`brew trust` needs Homebrew 5.1.15 or newer. If it reports "Unknown command", run `brew update` and try again.

VaultBreak is optional:

```bash
brew install steermesh/tap/vaultbreak
```

### One-liner (macOS and Linux, no Homebrew needed)

```bash
curl -fsSL https://raw.githubusercontent.com/SteerMesh/homebrew-tap/main/install.sh | bash
mesh setup
```

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/SteerMesh/homebrew-tap/main/install.ps1 | iex
mesh setup
```

## After install

`mesh setup` clones genoma to `~/.mesh/genoma`, installs the Synapse mate, offers daily auto-update, then checks for and installs missing dependencies (Node.js, npm, Git, kiro-cli, GitHub CLI, Python 3, uv, yq, and a container runtime). It does not install agents. Install the dev agents, skills, and rules next:

```bash
mesh install dev
```

Mates install from signed `*.steermesh.dev` manifests, not from Homebrew: `mesh mates install synapse|grid|pulse|reflex|axon`.

## What's in this tap

| Formula      | Purpose                                                  |
|--------------|----------------------------------------------------------|
| `mesh`       | AI steering rules compiler + agentic runtime + TUI       |
| `vaultbreak` | VaultBreak CLI — secrets, handoffs, MCP for agents       |

The `grid`, `meshgrid`, and `meshnet` formulas are deprecated. They stay in the tap so existing installs keep resolving. Install Grid with `mesh mates install grid` instead.

## Upgrade

```bash
brew upgrade steermesh/tap/mesh
mesh upgrade
```

`brew upgrade` moves the Mesh binary. `mesh upgrade` refreshes the mates already on the machine, and is the updater for one-liner and Windows installs.

## Documentation

- [CLI Reference](docs/CLI_REFERENCE.md)
- [Meshpad Guide](docs/MESHPAD_GUIDE.md)
- [MeshNet Spec](docs/MESHNET_SPEC.md) (historical; `meshnet` is deprecated)

## License

MIT
