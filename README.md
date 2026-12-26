# gist

Read and edit your GitHub Gists from the terminal.

```sh
gist
```

It opens your gists in a list, with the files of the one under the cursor below it, and a CLI does the same from a script:

- the files drawn with their syntax, and Markdown rendered
- a filter, fuzzy over what you type, with `file:`, `lang:`, `vis:`, `owner:` and `desc:` to look in one thing, `size:>200KB`, `updated:<7d` and `comments:>0` to go by size, age and comments, and tab to fill them in
- edits in your own editor, with the diff to read before anything is pushed, and a draft kept if you stop there
- a push that stops when the gist changed on GitHub since you opened it
- the gists you starred, and their comments
- the lists kept from the last launch, shown at once and then read again

<picture>
  <source media="(prefers-color-scheme: light)" srcset="docs/demo-light.gif">
  <img src="docs/demo.gif" alt="gist with made-up gists: looking through them, filtering them, and editing one">
</picture>

The [page](https://babarot.me/gist/) says the same in short.

## Install

With [Homebrew](https://brew.sh/):

```sh
brew install babarot/tap/gist
```

With [Nix](https://nixos.org/):

```sh
nix profile install github:babarot/nur-packages#gist
```

With Go:

```sh
go install github.com/babarot/gist/v2@latest
```

Or take a binary from the [releases](https://github.com/babarot/gist/releases).

gist reads GitHub with the account [gh](https://cli.github.com/) is logged in to (`gh auth login`), or with `GH_TOKEN` or `GITHUB_TOKEN`. The token needs the `gist` scope to change gists. `gist auth` says where it found one and what it can do.

## Verifying a release

Each archive of a release, and its checksums file, comes with a [build provenance attestation](https://docs.github.com/en/actions/security-for-github-actions/using-artifact-attestations/using-artifact-attestations-to-establish-provenance-for-builds) made by the release workflow. Check that an archive you downloaded was built by that workflow from this repository with the [GitHub CLI](https://cli.github.com/manual/gh_attestation_verify):

```bash
gh attestation verify gist_Darwin_arm64.tar.gz \
  --repo babarot/gist \
  --signer-workflow babarot/gist/.github/workflows/release.yaml \
  --source-ref refs/heads/main
```

A checksum taken from the same release only shows that the download matches that release; the attestation also shows that the archive was built by this repository's release workflow, not uploaded from somewhere else. Releases before the first one with attestations have none.

## Keys

`?` lists every key, and the line at the bottom shows the ones that work where you are. A few to start with:

| Key | |
|---|---|
| `j` `k`, `h` `l` | move, go to the previous or next file |
| `enter` | edit the file in your editor, then read the diff and push it |
| `n`, `D` | a new gist, delete |
| `space`, `V`, `u` | select gists for `D` to delete together, select all shown, clear the selection |
| `E`, `r` | change the description, rename the file |
| `y`, `Y` | copy the URL, copy the file |
| `/` | filter |
| `1` `2` | your gists, the ones you starred |
| `c`, `m` | the comments, Markdown as written |
| `J` `K`, `+` `-` | scroll the preview, change its height |

Keys are bound by the name of their action, and can be changed in the config file.

## Commands

Every command works without a terminal, and a gist is named by its ID, its URL, or a file in it.

```sh
gist list --public --json          # your gists, as JSON
gist view 1a2b3c main.go           # a file as it is written
gist new --public main.go go.mod   # a gist, printing its URL
echo hello | gist new -f hello.txt
gist edit 1a2b3c main.go           # in your editor
sed s/a/b/ main.go | gist edit 1a2b3c main.go
gist edit 1a2b3c --add go.sum --rename old.go=new.go -d 'a new description'
gist delete 1a2b3c --yes
gist open 1a2b3c
gist clone 1a2b3c
```

`gist --help` lists them all, and `gist <command> --help` their flags.

## Config

The first launch writes `~/.config/gist/config.toml` (or under `$XDG_CONFIG_HOME`), with every setting in a comment. A setting left out takes its default.

| Setting | Default | |
|---|---|---|
| `editor` | `""` | the editor; empty uses `$VISUAL`, then `$EDITOR`, then `vi` |
| `theme` | `"auto"` | `"auto"` follows the terminal's background; `"default"` is dark, `"latte"` light |
| `new.visibility` | `"secret"` | what a new gist is: `"secret"` or `"public"` |
| `list.lead` | `"file"` | the first column: `"file"`, or `"description"` alone, with a `FILES` column |
| `preview.markdown` | `"rendered"` | how `.md` files show: `"rendered"`, or `"plain"` as written |
| `[keys]` | | the keys of an action, such as `quit = ["q"]` |

`gist config check` reads the file and prints its mistakes, each where it is, without starting.

A release build looks for a newer release once a day; set `GIST_NO_UPDATE_CHECK` to turn that off.

## Files

| | |
|---|---|
| `~/.config/gist/config.toml` | the config file |
| `~/.cache/gist` | the lists and the contents last read |
| `~/.local/state/gist` | drafts, the preview's height, the log (`gist log` prints where) |

Each follows its `XDG_*_HOME` when set.

## Development

```sh
mise run test    # the tests, with the race detector
mise run lint    # golangci-lint
mise run demo    # record docs/demo.gif and docs/demo-light.gif with VHS in Docker
```

[docs/architecture.md](docs/architecture.md) shows how the packages are layered.

## License

MIT
