# Homebrew tap

Formulae for tools by [Caio Barbieri](https://github.com/caiolombello).

```sh
brew install caiolombello/tap/bornage
```

| Formula | What it is |
| --- | --- |
| `bornage` | [Read-only AWS inventory for people and terminal agents](https://github.com/caiolombello/bornage) |

Formulae build from the source of a tagged release.

## Updates

A daily workflow looks for a new release. It installs, tests and audits the formula on macOS, then opens a pull request. Close and reopen that pull request to run CI on Linux too, then merge it. To check at once, run the Bump workflow:

```sh
gh workflow run bump.yml -R caiolombello/homebrew-tap
```
