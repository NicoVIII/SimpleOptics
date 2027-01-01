project := "src/SimpleOptics.fsproj"
test_project := "tests/SimpleOptics.UnitTests.fsproj"

default:
    @just --list

# restore .NET tools, NuGet packages and the pnpm workspace
restore:
    dotnet tool restore
    dotnet restore {{ project }}
    dotnet restore {{ test_project }}
    pnpm install

# build for .NET, then compile to JavaScript with Fable
build: restore
    dotnet build {{ project }} -c Debug --no-restore
    dotnet build {{ test_project }} -c Debug --no-restore
    dotnet fable {{ project }} -o src/dist
    dotnet fable {{ test_project }} -e .test.js -o tests/dist

# run the tests on .NET (Expecto) and on JavaScript (vitest)
test: build
    dotnet run --project {{ test_project }}
    pnpm run test

# fail if any F# file is not formatted as fantomas would format it
format-check:
    dotnet tool restore
    dotnet fantomas --check src tests

# audit the workflows, actions and Dependabot config for security problems;
# offline, so that the result doesn't depend on the network or a token
audit:
    zizmor --offline --strict-collection .

# everything that must pass before a commit lands
check: audit format-check test

# print the changelog section for a release tag; fail if the tag is not v<declared version>
release-notes tag:
    @.github/scripts/release-notes.sh "{{ tag }}"

# pack the NuGet package into pack/, at the version src/SimpleOptics.fsproj declares
pack: restore
    dotnet pack {{ project }} -c Release -o pack
