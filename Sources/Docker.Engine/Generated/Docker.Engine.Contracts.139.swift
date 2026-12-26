public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Configs: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var configs: Docker.Engine.Path.Configs { .init(contract: contract) }
}

extension Docker.Engine.Path.Configs {
    public func list(filters: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.Config] {
        try await self.contract.configs.list(DockerEngineContracts.API.Configs.Request.ListQuery(filters: filters))
    }
}
