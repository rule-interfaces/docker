public import Docker_Engine_Types

extension Docker.Engine.Path.Swarm {
    public struct Update: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Swarm {
    public var update: Docker.Engine.Path.Swarm.Update { .init(contract: contract) }
}

extension Docker.Engine.Path.Swarm.Update {
    public func create(_ query: DockerEngineContracts.API.Swarm.Update.Request.CreateQuery, _ request: DockerEngineContracts.API.Swarm.Update.Request.Create) async throws(Docker.Engine.Failure) {
        try await self.contract.swarm.update.create(query, request)
    }
}
