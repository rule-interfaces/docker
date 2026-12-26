public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Plugins: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var plugins: Docker.Engine.Path.Plugins { .init(contract: contract) }
}

extension Docker.Engine.Path.Plugins {
    public func list(filters: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.Plugin] {
        try await self.contract.plugins.list(DockerEngineContracts.API.Plugins.Request.ListQuery(filters: filters))
    }
}
