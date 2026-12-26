public import Docker_Engine_Types

extension Docker.Engine.Path.Volumes {
    public struct Prune: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Volumes {
    public var prune: Docker.Engine.Path.Volumes.Prune { .init(contract: contract) }
}

extension Docker.Engine.Path.Volumes.Prune {
    public func create(filters: String? = nil) async throws(Docker.Engine.Failure) -> DockerEngineContracts.API.Volumes.Prune.Reply.Create {
        try await self.contract.volumes.prune.create(DockerEngineContracts.API.Volumes.Prune.Request.CreateQuery(filters: filters))
    }
}
