public import Docker_Engine_Types

extension Docker.Engine.Path.System {
    public struct Df: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.System {
    public var df: Docker.Engine.Path.System.Df { .init(contract: contract) }
}

extension Docker.Engine.Path.System.Df {
    public func get(
        type: [DockerEngineContracts.API.System.Df.Request.GetQuery.TypeValue]? = nil,
        verbose: Bool? = nil
    ) async throws(Docker.Engine.Failure) -> DockerEngineContracts.API.System.Df.Reply.Get {
        try await self.contract.system.df.get(DockerEngineContracts.API.System.Df.Request.GetQuery(type: type, verbose: verbose))
    }
}
