# Deckium plugins

The public, signed plugin registry for Deckium's app-aware Stream Deck panels.

Open **Home → Plugins** on the Neo to browse and install integrations, or
open **Apps** and focus a supported application to see its offer. No GitHub
account is required. Existing installations work offline.

| Plugin | Features | Access |
| --- | --- | --- |
| [Cities: Skylines II](cities/) | City statistics and simulation controls | Game telemetry and commands, separately approved companion mod |
| [Dolphin](dolphin/) | Quick access to common folders | Open folders |
| [Konsole](v2/konsole/) | Tabs, split panes and chmod calculator | Tabs and splits |
| [T3 Code](v3/t3code/) | Threads, projects, models, effort and usage limits | T3 keys and local project menu |

## How distribution works

Current controllers use the [API 3 catalog](v3/registry.json), which includes
compatible API 1 and API 2 plugins. API 2 controllers use the
[API 2 catalog](v2/registry.json), and older controllers use the
[original catalog](registry.json) and the
[display-only Konsole calculator](konsole/).

Deckium verifies each catalog against its adjacent Ed25519
signature using a public key pinned in the
controller. App matching runs locally. The controller fetches a selected
plugin's main.rhai on installation or update and checks its SHA-256 digest
against the signed index. The Cities companion DLL has a separate checksum
pinned in Deckium and requires explicit approval.

Each plugin directory contains its manifest and script. The manifest in the
signed index determines the access shown on the device. Maintainers regenerate
and sign the index after reviewing package changes. Preserve LF line endings
and bump the semantic version for each new release.

## License

Deckium’s first-party plugins, their documentation and the Deckium Cities
companion are available under the [MIT License](LICENSE). Keep the copyright
and license notice with redistributed copies. The [companion source](https://github.com/pennyopen/deckium/tree/master/plugins/cities)
lives in the controller repository.

Independent plugin authors can choose their own licenses. Third-party code
and artwork retain their original terms. The license grants no trademark
rights to the Deckium name or logos.
