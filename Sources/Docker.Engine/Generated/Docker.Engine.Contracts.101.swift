public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct System: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var system: Docker.Engine.Path.System { .init(contract: contract) }
}
