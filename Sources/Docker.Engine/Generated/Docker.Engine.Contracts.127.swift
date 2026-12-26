public import Docker_Engine_Types

extension Docker.Engine.Path.Swarm {
    public struct Unlockkey: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Swarm {
    public var unlockkey: Docker.Engine.Path.Swarm.Unlockkey { .init(contract: contract) }
}

extension Docker.Engine.Path.Swarm.Unlockkey {
    public func get() async throws(Docker.Engine.Failure) -> DockerEngineContracts.API.Swarm.Unlockkey.Reply.Get { try await self.contract.swarm.unlockkey.get() }
}
