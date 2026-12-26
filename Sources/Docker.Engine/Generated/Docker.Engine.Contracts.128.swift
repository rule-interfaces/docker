public import Docker_Engine_Types

extension Docker.Engine.Path.Swarm {
    public struct Unlock: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Swarm {
    public var unlock: Docker.Engine.Path.Swarm.Unlock { .init(contract: contract) }
}

extension Docker.Engine.Path.Swarm.Unlock {
    public func create(unlockKey: String? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.swarm.unlock.create(DockerEngineContracts.API.Swarm.Unlock.Request.Create(unlockKey: unlockKey))
    }
}
