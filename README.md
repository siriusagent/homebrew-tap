# Sirius CLI for macOS

Install the signed [Sirius CLI beta](https://github.com/siriusagent/siriusagent/releases/tag/cli-v0.1.0-beta.3) with Homebrew. The CLI runs independently of Sirius.app and includes its own Python runtime.

| Mac | Minimum macOS |
| --- | --- |
| Apple silicon | Sonoma 14 |
| Intel | Sequoia 15 |

## Install

```sh
brew install siriusagent/tap/sirius
sirius --version
sirius --help
```

The cask downloads the appropriate notarized archive for your Mac and checks its SHA-256 digest. By installing, you agree to the [Sirius license](https://github.com/siriusagent/siriusagent/releases/download/cli-v0.1.0-beta.3/License.txt).

If you previously installed Sirius another way, run `type -a sirius` to see which copy your shell finds first. The CLI uses your existing Sirius configuration and history under `~/.sirius`. Set `SIRIUS_HOME` to use another directory. Keychain access still uses your login account.

## Update

```sh
brew update
brew upgrade siriusagent/tap/sirius
```

## Uninstall

```sh
brew uninstall siriusagent/tap/sirius
brew untap siriusagent/tap
```

Uninstalling the command leaves your Sirius settings and conversations in place.
