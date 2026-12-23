# Homebrew tap

Formulae for tools by [Caio Barbieri](https://github.com/caiolombello).

```sh
brew install caiolombello/tap/bornage
```

| Formula | What it is |
| --- | --- |
| `bornage` | [Read-only AWS inventory for people and terminal agents](https://github.com/caiolombello/bornage) |

Formulae build from the source of a tagged release.

## Update a formula

Change `url` and `sha256` in `Formula/`, open a pull request and wait for CI. It installs, tests and audits the formula on macOS and Linux.

```sh
curl -sL https://github.com/caiolombello/bornage/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
```
