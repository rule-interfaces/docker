public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Containers: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var containers: Docker.Engine.Path.Containers { .init(contract: contract) }
}
