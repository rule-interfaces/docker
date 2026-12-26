public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Exec: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var exec: Docker.Engine.Path.Exec { .init(contract: contract) }
}
