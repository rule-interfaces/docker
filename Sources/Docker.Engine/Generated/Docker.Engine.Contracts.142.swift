public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Distribution: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var distribution: Docker.Engine.Path.Distribution { .init(contract: contract) }
}
