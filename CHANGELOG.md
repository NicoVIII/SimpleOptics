# Changelog
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [2.0.1] - 2026-12-12

### Added

- Package tags for the supported Fable targets: JavaScript and .NET
- Debug information embedded in the assembly

### Fixed

- Generated build files are no longer shipped in the `fable` folder of the package
- The package has a description instead of NuGet's placeholder
- README examples that did not compile, such as `Optic.set` with its arguments swapped

## [2.0.0] - 2026-03-20

### Changed

- Depend on .NET 10 instead of .NET 8

## [1.0.0] - 2025-07-27

### Changed

- Depend on .NET 8 instead of .NET 6

## [0.3.2] - 2022-05-01

### Fixed
- Hopefully made it now usable from fable by fixing issue in packing

## [0.3.1] - 2022-04-30

### Fixed
- Hopefully made it now usable from fable by removing paket from lib

## [0.3.0] - 2022-04-30

### Added
- Fable support

## [0.2.0] - 2022-04-17

### Added
- UnitTests
- MapOptic preset

## [0.1.0] - 2022-01-29
### Added
- Basics
- Lens support
- Prism support

[Unreleased]: https://github.com/NicoVIII/SimpleOptics/compare/v2.0.1...HEAD
[2.0.1]: https://github.com/NicoVIII/SimpleOptics/releases/tag/v2.0.1
[2.0.0]: https://github.com/NicoVIII/SimpleOptics/releases/tag/v2.0.0
[1.0.0]: https://github.com/NicoVIII/SimpleOptics/releases/tag/v1.0.0
[0.3.2]: https://github.com/NicoVIII/SimpleOptics/releases/tag/v0.3.2
[0.3.1]: https://github.com/NicoVIII/SimpleOptics/releases/tag/v0.3.1
[0.3.0]: https://github.com/NicoVIII/SimpleOptics/releases/tag/v0.3.0
[0.2.0]: https://github.com/NicoVIII/SimpleOptics/releases/tag/v0.2.0
[0.1.0]: https://github.com/NicoVIII/SimpleOptics/releases/tag/v0.1.0
