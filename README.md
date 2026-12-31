# rhsev/tap

Homebrew formulae and casks for the tools at
[github.com/rhsev](https://github.com/rhsev).

```sh
brew install rhsev/tap/grubber
```

Homebrew loads formulae from a tap like this one only when you trust it.
Installing a formula by its full name, as above, trusts that one formula.
`fileregister`, `matterbase`, `mark-twin` and `album-kit` depend on other
formulae here, so trust the tap once before you install them:

```sh
brew tap rhsev/tap
brew trust rhsev/tap
brew install fileregister
```

| Formula | Installs | What it is |
|---|---|---|
| `grubber` | `grubber` | Data retrieval for Markdown and other text files with metadata |
| `fileanchor` | `fileanchor` | Metadata engine that gives files a durable identity |
| `fileregister` | `register` | Tagging and reference layer for files, with permanent ids |
| `matterbase` | `matterbase` | Table view on frontmatter and YAML records in Markdown notes |
| `mark-twin` | `twin` | Sync configuration between hosts from Markdown files |
| `album-kit` | `album-kit` | Photo albums from a Markdown note, for a Hugo website or a document |

| Cask | Installs | What it is |
|---|---|---|
| `ticker` | `Ticker.app`, `ticker` | LED dot-matrix ticker for the menu bar, Apple Silicon only |
| `offpiste` | `offpiste.app` | Scrolls one window while you work in another, macOS 27.3 or later |

```sh
brew install --cask rhsev/tap/ticker
```

The formulae are for macOS. `grubber`, `matterbase` and `mark-twin` install
the release binary for Apple Silicon or Intel. `fileregister` and `album-kit`
install the release binary for Apple Silicon. `fileanchor` is built from
source with the Swift compiler of the Command Line Tools.

`fileregister`, `matterbase` and `mark-twin` install `grubber` with them,
`fileregister` also installs `fileanchor`. `album-kit` installs `fileregister`
and Hugo.

On Linux, take the binaries from each project's release page.

`fileanchor` and `fileregister` are under the PolyForm Noncommercial License,
the others under MIT.

## Updating a formula or cask

After a release, `scripts/bump` writes the new version and checksums:

```sh
scripts/bump grubber      # the latest release
scripts/bump --all        # every formula and cask
scripts/bump -n --all     # only show what would change
```
