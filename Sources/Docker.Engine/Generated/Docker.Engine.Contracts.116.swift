public import Docker_Engine_Types

extension Docker.Engine.Path.Plugins {
    public struct Pull: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Plugins {
    public var pull: Docker.Engine.Path.Plugins.Pull { .init(contract: contract) }
}

extension Docker.Engine.Path.Plugins.Pull {
    public func create(
        _ query: DockerEngineContracts.API.Plugins.Pull.Request.CreateQuery,
        _ headers: DockerEngineContracts.API.Plugins.Pull.Request.CreateHeaders,
        _ request: [Docker.Engine.PluginPrivilege]
    ) async throws(Docker.Engine.Failure) {
        try await self.contract.plugins.pull.create(query, headers, request)
    }
}
