# Engineering Standards

Shared engineering standards for projects, written for both human contributors and coding agents. Each project generates its own self-contained `AGENTS.md` from these sources and commits it, so contributors and agents need no access to this repository.

## Layout

| Path | Content |
|---|---|
| `core.md` | Rules for every project: workflow, code quality, security, comments, Git, versioning, testing, common conventions |
| `languages/<name>.md` | Language-specific conventions: `ansible`, `go`, `node`, `python`, `rails`, `ruby`, `terraform` |
| `scripts/generate.sh` | Assembles `core.md` and the selected languages into one file |

## Using the standards in a project

From a local checkout of this repository, pinned to a tag where one exists:

```sh
/path/to/engineering-standards/scripts/generate.sh --lang go,terraform --output /path/to/project/AGENTS.md
```

Commit the generated `AGENTS.md`. The first line records the source version. Do not edit the file by hand.

Tools that read a different filename can use a symlink:

```sh
ln -s AGENTS.md CLAUDE.md
```

### Keeping it current

Add a check to the project's CI or Makefile so a stale file fails the build:

```sh
/path/to/engineering-standards/scripts/generate.sh --lang go --check
```

`--check` exits 1 if the file differs from the generated content and never modifies it.

### Project-specific rules

Put them in the project's README `Development` section, not in the generated file. `core.md` makes that section take precedence over these standards, except that it may not weaken the Security section.

## `generate.sh` options

| Option | Meaning |
|---|---|
| `--lang a,b` | Languages to include, in order (required). Names must match a file in `languages/`. |
| `--output FILE` | Target file (default `AGENTS.md`) |
| `--check` | Compare instead of write. Exit 0 if current, 1 if stale, 2 on error. |

The script reads local files only and makes no network calls.

## Development

Prerequisites (macOS):

```sh
brew install bats-core shellcheck
```

```sh
make test    # bats tests
make lint    # shellcheck
make check   # both
```

CI (`.github/workflows/test.yml`) runs `make check` on pushes to `main` and on pull requests.

To add a language, create `languages/<name>.md` starting with a `## <Name>` heading and list it in this README.

## Versioning

Releases follow Semantic Versioning with `v`-prefixed tags. Projects should generate from a tagged checkout so their `AGENTS.md` changes only when they choose to update.

## License

MIT — see [LICENSE](LICENSE). Dependencies are licensed separately under their
own terms.

