public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Networks: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var networks: Docker.Engine.Path.Networks { .init(contract: contract) }
}

extension Docker.Engine.Path.Networks {
    public func list(filters: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.NetworkSummary] {
        try await self.contract.networks.list(DockerEngineContracts.API.Networks.Request.ListQuery(filters: filters))
    }
}
