# rhsev/tap

Homebrew formulae for the command-line tools at
[github.com/rhsev](https://github.com/rhsev).

```sh
brew install rhsev/tap/grubber
```

| Formula | Installs | What it is |
|---|---|---|
| `grubber` | `grubber` | Data retrieval for Markdown and other text files with metadata |
| `fileanchor` | `fileanchor` | Metadata engine that gives files a durable identity |
| `fileregister` | `register` | Tagging and reference layer for files, with permanent ids |
| `matterbase` | `matterbase` | Table view on frontmatter and YAML records in Markdown notes |
| `mark-twin` | `twin` | Sync configuration between hosts from Markdown files |

The formulae are for macOS. `grubber`, `matterbase` and `mark-twin` install
the release binary for Apple Silicon or Intel. `fileregister` installs the
release binary for Apple Silicon. `fileanchor` is built from source with the
Swift compiler of the Command Line Tools.

`fileregister`, `matterbase` and `mark-twin` install `grubber` with them,
`fileregister` also installs `fileanchor`.

On Linux, take the binaries from each project's release page.

`fileanchor` and `fileregister` are under the PolyForm Noncommercial License,
the others under MIT.
