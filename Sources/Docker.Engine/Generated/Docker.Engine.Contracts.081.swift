public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Images: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var images: Docker.Engine.Path.Images { .init(contract: contract) }
}
