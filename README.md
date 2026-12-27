# Deckium plugins

The public, signed plugin registry for Deckium's app-aware Stream Deck panels.

Open **Home → Plugins** on the Neo to browse and install integrations, or
open **Apps** and focus a supported application to see its offer. No GitHub
account is required. Existing installations work offline.

| Plugin | Features | Access |
| --- | --- | --- |
| [Cities: Skylines II](cities/) | City statistics and simulation controls | Game telemetry and commands, separately approved companion mod |
| [Dolphin](dolphin/) | Quick access to common folders | Open folders |
| [Konsole](konsole/) | Interactive chmod calculator | Display only |

## How distribution works

Deckium verifies [registry.json](registry.json) against the detached Ed25519
signature in [registry.sig](registry.sig) using a public key pinned in the
controller. App matching runs locally. The controller fetches a selected
plugin's main.rhai on installation or update and checks its SHA-256 digest
against the signed index. The Cities companion DLL has a separate checksum
pinned in Deckium and requires explicit approval.

Each plugin directory contains its manifest and script. The manifest in the
signed index determines the access shown on the device. Maintainers regenerate
and sign the index after reviewing package changes. Preserve LF line endings
and bump the semantic version for each new release.
