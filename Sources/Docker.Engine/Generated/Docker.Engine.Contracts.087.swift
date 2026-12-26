public import Byte
public import Docker_Engine_Types

extension Docker.Engine.Path.Images {
    public struct Load: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Images {
    public var load: Docker.Engine.Path.Images.Load { .init(contract: contract) }
}

extension Docker.Engine.Path.Images.Load {
    public func create(_ query: DockerEngineContracts.API.Images.Load.Request.CreateQuery, _ request: [Byte]) async throws(Docker.Engine.Failure) {
        try await self.contract.images.load.create(query, request)
    }
}
