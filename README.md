# rhsev/tap

Homebrew formulae for the command-line tools at
[github.com/rhsev](https://github.com/rhsev).

```sh
brew install rhsev/tap/grubber
```

| Formula | Installs | What it is |
|---|---|---|
| `grubber` | `grubber`, `commenter` | Data retrieval for Markdown and other text files with metadata |
| `fileanchor` | `fileanchor` | Metadata engine that gives files a durable identity |
| `fileregister` | `register` | Tagging and reference layer for files, with permanent ids |
| `matterbase` | `matterbase` | Table view on frontmatter and YAML records in Markdown notes |
| `mark-twin` | `twin` | Sync configuration between hosts from Markdown files |

Every formula builds from source. `fileregister`, `matterbase` and
`mark-twin` install `grubber` with them, `fileregister` also installs
`fileanchor`.

On macOS `fileanchor` is built with Swift from the Command Line Tools. On
Linux it is built with Go.

`fileanchor` and `fileregister` are under the PolyForm Noncommercial License,
the others under MIT.
