public import Docker_Engine_Types

extension Docker.Engine.Path.Containers.Item {
    public struct Stats: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Containers.Item {
    public var stats: Docker.Engine.Path.Containers.Item.Stats { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Containers.Item.Stats {
    public func get(stream: Bool? = nil, oneShot: Bool? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerStatsResponse {
        try await self.contract.containers.stats.get(id: self.id, DockerEngineContracts.API.Containers.Stats.Request.GetQuery(stream: stream, oneShot: oneShot))
    }
}
