# strain

Use this package when a value is strain: how much a material stretches, relative to its length.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/strain", branch: "main")`
- `.product(name: "Strain", package: "strain")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Strain` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Strain

- `Strain` (enum)
- `Strain.Ratio` (enum)
- `Strain.Ratio.Value` (typealias)
- `Strain.Value` (typealias)
