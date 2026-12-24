# docker

Docker's API, for Swift

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/docker", branch: "main")`
- `.product(name: "Docker", package: "docker")`
- `.product(name: "Docker Release", package: "docker")`, which needs `traits: ["Release"]` on the `.package` line

## Products

- `Docker` (library)
- `Docker Release` (library)

## Traits

- `Release`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Docker

- `Docker` (enum)
- `Docker.API` (struct)
- `Docker.API.Interface` (protocol)
- `Docker.Container` (struct)
- `Docker.Failure` (struct)

## Operations

### `Docker.API`

- `network(_:)`
- `start(_:)`
- `execute(_:in:)`
- `run(_:_:in:platform:)`
- `address(of:port:)`
- `running(_:)`
- `log(of:lines:)`
- `remove(_:network:)`
- `images(of:label:)`
- `build(_:platform:contexts:labels:in:)`
- `push(_:)`
- `digests(of:)`
- `tag(_:as:)`
- `untag(_:)`
