public import Docker_Engine_Types

extension Docker.Engine.Path.Swarm {
    public struct Leave: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Swarm {
    public var leave: Docker.Engine.Path.Swarm.Leave { .init(contract: contract) }
}

extension Docker.Engine.Path.Swarm.Leave {
    public func create(force: Bool? = nil) async throws(Docker.Engine.Failure) { try await self.contract.swarm.leave.create(DockerEngineContracts.API.Swarm.Leave.Request.CreateQuery(force: force)) }
}
