# Contributing

## Setup

Open the repository in its [devcontainer](https://containers.dev/). It brings every tool, installs the git hook and restores the dependencies on start.

To work without it, install the .NET SDK, Node.js, pnpm, [just](https://just.systems/) and [lefthook](https://lefthook.dev/). [`devcontainer.json`](.devcontainer/devcontainer.json) pins the versions in use. Then run once:

```sh
lefthook install
just restore
```

## Checks

```sh
just check
```

This checks the formatting, then runs the same tests twice: on .NET and, compiled with Fable, on JavaScript. It has to pass before a change lands. `just` on its own lists the single steps.

- **Formatting:** `dotnet fantomas src tests` fixes what the check reports.
- **Pre-commit hook:** runs only the checks your staged files need, so a commit that touches only Markdown runs none.
- **CI:** runs `just check` on every pull request, with the tool versions from `devcontainer.json`. Changes to `.devcontainer/` also run it inside the devcontainer.

To update the .NET SDK, Node.js, pnpm, just or lefthook, change the version in `devcontainer.json`. CI follows it.

## Landing a change

1. Work on a branch and open a pull request against `main`. Direct pushes to `main` are blocked.
2. If users of the package will notice the change, add a line under `Unreleased` in [`CHANGELOG.md`](CHANGELOG.md).
3. The pull request can be merged once the `build` check is green and the branch is up to date with `main`.

## Releasing

For maintainers:

1. Land a pull request that turns the `Unreleased` section of `CHANGELOG.md` into `[<version>] - <date>` and opens a new, empty `Unreleased`. In the link list at the end of the file, add the new version and make `[Unreleased]` compare from it.
2. Tag that commit on `main` as `v<version>` and push the tag. [`pack.yml`](.github/workflows/pack.yml) then packs the library and creates the GitHub release, with the changelog section as its notes and the `.nupkg` attached.
3. Upload the `.nupkg` to [nuget.org](https://www.nuget.org/packages/NicoVIII.SimpleOptics/) by hand. The workflow does not do this.

`just pack <version>` builds the package locally into `pack/`.
