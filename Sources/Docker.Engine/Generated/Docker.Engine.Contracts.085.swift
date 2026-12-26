public import Docker_Engine_Types

extension Docker.Engine.Path.Images {
    public struct Prune: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Images {
    public var prune: Docker.Engine.Path.Images.Prune { .init(contract: contract) }
}

extension Docker.Engine.Path.Images.Prune {
    public func create(filters: String? = nil) async throws(Docker.Engine.Failure) -> DockerEngineContracts.API.Images.Prune.Reply.Create {
        try await self.contract.images.prune.create(DockerEngineContracts.API.Images.Prune.Request.CreateQuery(filters: filters))
    }
}
