# Contributing

## Setup

Open the repository in its [devcontainer](https://containers.dev/). It brings every tool, installs the git hook and restores the dependencies on start.

To work without it, install the .NET SDK, Node.js, pnpm, [just](https://just.systems/), [lefthook](https://lefthook.dev/) and [zizmor](https://docs.zizmor.sh/). [`devcontainer.json`](.devcontainer/devcontainer.json) pins the versions in use. Then run once:

```sh
lefthook install
just restore
```

## Checks

```sh
just check
```

This audits the GitHub Actions and Dependabot configuration for security problems and checks the formatting, then runs the same tests twice: on .NET and, compiled with Fable, on JavaScript. It has to pass before a change lands. `just` on its own lists the single steps.

- **Formatting:** `dotnet fantomas src tests` fixes what the check reports.
- **Audit:** pin an action to its full commit SHA, with the version in a trailing comment. If a finding has to stay, ignore it on its line, with the reason: `# zizmor: ignore[<audit>] <reason>`.
- **Pre-commit hook:** runs only the checks your staged files need, so a commit that touches only Markdown runs none.
- **CI:** runs `just check` on every pull request, with the tool versions from `devcontainer.json`. Changes to `.devcontainer/` also run it inside the devcontainer.

To update the .NET SDK, Node.js, pnpm, just, lefthook or zizmor, change the version in `devcontainer.json`. CI follows it.

## Landing a change

Pull requests are accepted at the AI levels 0, R and W, but not X. The [AI policy](https://github.com/NicoVIII/.github/blob/main/AI_POLICY.md) says what that means and how the maintainer works with AI.

1. Work on a branch and open a pull request against `main`. Direct pushes to `main` are blocked.
2. If users of the package will notice the change, add a line under `Unreleased` in [`CHANGELOG.md`](CHANGELOG.md).
3. The pull request can be merged once the `build` check is green and the branch is up to date with `main`.

## Releasing

For maintainers:

1. Land a pull request that sets `<Version>` in [`src/SimpleOptics.fsproj`](src/SimpleOptics.fsproj) and turns the `Unreleased` section of `CHANGELOG.md` into `[<version>] - <date>`, with a new, empty `Unreleased` above it. In the link list at the end of the file, add the new version and make `[Unreleased]` compare from it.
2. Tag that commit on `main` as `v<version>` and push the tag. [`pack.yml`](.github/workflows/pack.yml) then publishes the package to [nuget.org](https://www.nuget.org/packages/NicoVIII.SimpleOptics/) and creates the GitHub release, with the changelog section as its notes and the `.nupkg` attached. It publishes nothing if the tag doesn't match `<Version>` or the changelog has no entries for it.

`just release-notes v<version>` runs that check locally and prints the notes. `just pack` builds the package into `pack/`.

The workflow needs no stored API key: nuget.org accepts it through a [Trusted Publishing](https://learn.microsoft.com/nuget/nuget-org/trusted-publishing) policy, which names this repository and `pack.yml`. Renaming the workflow file means updating the policy.
