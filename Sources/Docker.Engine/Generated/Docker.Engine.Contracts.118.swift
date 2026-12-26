public import Docker_Engine_Types

extension Docker.Engine.Path.Plugins {
    public struct Item: Sendable {
        package let contract: DockerEngineContracts.API
        package let name: String
    }
}

extension Docker.Engine.Path.Plugins {
    public func callAsFunction(_ name: String) -> Docker.Engine.Path.Plugins.Item { .init(contract: contract, name: name) }
}

extension Docker.Engine.Path.Plugins.Item {
    public func delete(force: Bool? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.Plugin {
        try await self.contract.plugins.delete(name: self.name, DockerEngineContracts.API.Plugins.Request.DeleteQuery(force: force))
    }

    public func enable(timeout: Int64? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.plugins.enable(name: self.name, DockerEngineContracts.API.Plugins.Request.EnableQuery(timeout: timeout))
    }

    public func disable(force: Bool? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.plugins.disable(name: self.name, DockerEngineContracts.API.Plugins.Request.DisableQuery(force: force))
    }

    public func upgrade(
        _ query: DockerEngineContracts.API.Plugins.Request.UpgradeQuery,
        _ headers: DockerEngineContracts.API.Plugins.Request.UpgradeHeaders,
        _ request: [Docker.Engine.PluginPrivilege]
    ) async throws(Docker.Engine.Failure) {
        try await self.contract.plugins.upgrade(name: self.name, query, headers, request)
    }

    public func push() async throws(Docker.Engine.Failure) { try await self.contract.plugins.push(name: self.name) }

    public func set(_ request: [String]) async throws(Docker.Engine.Failure) { try await self.contract.plugins.set(name: self.name, request) }
}
