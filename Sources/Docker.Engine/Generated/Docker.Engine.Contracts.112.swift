public import Docker_Engine_Types

extension Docker.Engine.Path.Networks {
    public struct Prune: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Networks {
    public var prune: Docker.Engine.Path.Networks.Prune { .init(contract: contract) }
}

extension Docker.Engine.Path.Networks.Prune {
    public func create(filters: String? = nil) async throws(Docker.Engine.Failure) -> DockerEngineContracts.API.Networks.Prune.Reply.Create {
        try await self.contract.networks.prune.create(DockerEngineContracts.API.Networks.Prune.Request.CreateQuery(filters: filters))
    }
}
