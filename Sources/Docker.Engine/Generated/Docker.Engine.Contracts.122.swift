public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Swarm: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var swarm: Docker.Engine.Path.Swarm { .init(contract: contract) }
}

extension Docker.Engine.Path.Swarm {
    public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Swarm { try await self.contract.swarm.get() }
}
