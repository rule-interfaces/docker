# docker-api

Docker's API, for Swift

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/docker-api", branch: "main")`
- `.product(name: "Docker", package: "docker-api")`
- `.product(name: "Docker Release", package: "docker-api")`, which needs `traits: ["Release"]` on the `.package` line
- `.product(name: "Docker Engine", package: "docker-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

Module `XML` here has the same name as the one of apple/swift-mmio, and no alias is known to build both into one app.

## Products

- `Docker` (library)
- `Docker Release` (library)
- `Docker Engine` (library)

## Traits

- `Release`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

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

### `Docker.Engine.API.Auth`

- `create(_:)`: `POST /`

### `Docker.Engine.API.Build`

- `create(_:_:_:)`: `POST /`

### `Docker.Engine.API.Build.Prune`

- `create(_:)`: `POST /`

### `Docker.Engine.API.Commit`

- `create(_:_:)`: `POST /`

### `Docker.Engine.API.Configs`

- `list(_:)`: `GET /`
- `get(id:)`: `GET /`
- `delete(id:)`: `DELETE /`
- `update(id:_:_:)`: `POST /`

### `Docker.Engine.API.Configs.Create`

- `create(_:)`: `POST /`

### `Docker.Engine.API.Containers`

- `resize(id:_:)`: `POST /`
- `start(id:_:)`: `POST /`
- `stop(id:_:)`: `POST /`
- `restart(id:_:)`: `POST /`
- `kill(id:_:)`: `POST /`
- `update(id:_:)`: `POST /`
- `rename(id:_:)`: `POST /`
- `pause(id:)`: `POST /`
- `unpause(id:)`: `POST /`
- `wait(id:_:)`: `POST /`
- `delete(id:_:)`: `DELETE /`
- `exec(id:_:)`: `POST /`

### `Docker.Engine.API.Containers.Archive`

- `get(id:_:)`: `GET /`
- `replace(id:_:_:)`: `PUT /`
- `head(id:_:)`: `HEAD /`

### `Docker.Engine.API.Containers.Attach`

- `callAsFunction(id:_:)`

### `Docker.Engine.API.Containers.Attach.Ws`

- `get(id:_:)`: `GET /`

### `Docker.Engine.API.Containers.Changes`

- `list(id:)`: `GET /`

### `Docker.Engine.API.Containers.Create`

- `create(_:_:)`: `POST /`

### `Docker.Engine.API.Containers.Export`

- `get(id:)`: `GET /`

### `Docker.Engine.API.Containers.Json`

- `list(_:)`: `GET /`
- `get(id:_:)`: `GET /`

### `Docker.Engine.API.Containers.Logs`

- `get(id:_:)`: `GET /`

### `Docker.Engine.API.Containers.Prune`

- `create(_:)`: `POST /`

### `Docker.Engine.API.Containers.Stats`

- `get(id:_:)`: `GET /`

### `Docker.Engine.API.Containers.Top`

- `get(id:_:)`: `GET /`

### `Docker.Engine.API.Distribution.Json`

- `get(name:)`: `GET /`

### `Docker.Engine.API.Events`

- `get(_:)`: `GET /`

### `Docker.Engine.API.Exec`

- `start(id:_:)`: `POST /`
- `resize(id:_:)`: `POST /`

### `Docker.Engine.API.Exec.Json`

- `get(id:)`: `GET /`

### `Docker.Engine.API.Images`

- `push(name:_:_:)`: `POST /`
- `tag(name:_:)`: `POST /`
- `delete(name:_:)`: `DELETE /`

### `Docker.Engine.API.Images.Attestations`

- `list(name:_:)`: `GET /`

### `Docker.Engine.API.Images.Create`

- `create(_:_:_:)`: `POST /`

### `Docker.Engine.API.Images.Get`

- `get(name:_:)`
- `get(_:)`

### `Docker.Engine.API.Images.History`

- `list(name:_:)`: `GET /`

### `Docker.Engine.API.Images.Json`

- `list(_:)`: `GET /`
- `get(name:_:)`: `GET /`

### `Docker.Engine.API.Images.Load`

- `create(_:_:)`: `POST /`

### `Docker.Engine.API.Images.Prune`

- `create(_:)`: `POST /`

### `Docker.Engine.API.Images.Search`

- `list(_:)`: `GET /`

### `Docker.Engine.API.Info`

- `get()`: `GET /`

### `Docker.Engine.API.Networks`

- `list(_:)`: `GET /`
- `get(id:_:)`: `GET /`
- `delete(id:)`: `DELETE /`
- `connect(id:_:)`: `POST /`
- `disconnect(id:_:)`: `POST /`

### `Docker.Engine.API.Networks.Create`

- `create(_:)`: `POST /`

### `Docker.Engine.API.Networks.Prune`

- `create(_:)`: `POST /`

### `Docker.Engine.API.Nodes`

- `list(_:)`: `GET /`
- `get(id:)`: `GET /`
- `delete(id:_:)`: `DELETE /`
- `update(id:_:_:)`: `POST /`

### `Docker.Engine.API.Ping`

- `get()`: `GET /`
- `head()`: `HEAD /`

### `Docker.Engine.API.Plugins`

- `list(_:)`: `GET /`
- `delete(name:_:)`: `DELETE /`
- `enable(name:_:)`: `POST /`
- `disable(name:_:)`: `POST /`
- `upgrade(name:_:_:_:)`: `POST /`
- `push(name:)`: `POST /`
- `set(name:_:)`: `POST /`

### `Docker.Engine.API.Plugins.Create`

- `create(_:_:)`: `POST /`

### `Docker.Engine.API.Plugins.Json`

- `get(name:)`: `GET /`

### `Docker.Engine.API.Plugins.Privileges`

- `list(_:)`: `GET /`

### `Docker.Engine.API.Plugins.Pull`

- `create(_:_:_:)`: `POST /`

### `Docker.Engine.API.Secrets`

- `list(_:)`: `GET /`
- `get(id:)`: `GET /`
- `delete(id:)`: `DELETE /`
- `update(id:_:_:)`: `POST /`

### `Docker.Engine.API.Secrets.Create`

- `create(_:)`: `POST /`

### `Docker.Engine.API.Services`

- `list(_:)`: `GET /`
- `get(id:_:)`: `GET /`
- `delete(id:)`: `DELETE /`
- `update(id:_:_:_:)`: `POST /`

### `Docker.Engine.API.Services.Create`

- `create(_:_:)`: `POST /`

### `Docker.Engine.API.Services.Logs`

- `get(id:_:)`: `GET /`

### `Docker.Engine.API.Session`

- `create()`: `POST /`

### `Docker.Engine.API.Swarm`

- `get()`: `GET /`

### `Docker.Engine.API.Swarm.Init`

- `create(_:)`: `POST /`

### `Docker.Engine.API.Swarm.Join`

- `create(_:)`: `POST /`

### `Docker.Engine.API.Swarm.Leave`

- `create(_:)`: `POST /`

### `Docker.Engine.API.Swarm.Unlock`

- `create(_:)`: `POST /`

### `Docker.Engine.API.Swarm.Unlockkey`

- `get()`: `GET /`

### `Docker.Engine.API.Swarm.Update`

- `create(_:_:)`: `POST /`

### `Docker.Engine.API.System.Df`

- `get(_:)`: `GET /`

### `Docker.Engine.API.Tasks`

- `list(_:)`: `GET /`
- `get(id:)`: `GET /`

### `Docker.Engine.API.Tasks.Logs`

- `get(id:_:)`: `GET /`

### `Docker.Engine.API.Version`

- `get()`: `GET /`

### `Docker.Engine.API.Volumes`

- `get(_:)`
- `get(name:)`
- `replace(name:_:_:)`: `PUT /`
- `delete(name:_:)`: `DELETE /`

### `Docker.Engine.API.Volumes.Create`

- `create(_:)`: `POST /`

### `Docker.Engine.API.Volumes.Prune`

- `create(_:)`: `POST /`
