public import Docker_Engine_Types

extension Docker.Engine.Path.Containers {
    public struct Prune: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Containers {
    public var prune: Docker.Engine.Path.Containers.Prune { .init(contract: contract) }
}

extension Docker.Engine.Path.Containers.Prune {
    public func create(filters: String? = nil) async throws(Docker.Engine.Failure) -> DockerEngineContracts.API.Containers.Prune.Reply.Create {
        try await self.contract.containers.prune.create(DockerEngineContracts.API.Containers.Prune.Request.CreateQuery(filters: filters))
    }
}
