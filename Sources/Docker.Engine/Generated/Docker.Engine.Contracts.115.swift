public import Docker_Engine_Types

extension Docker.Engine.Path.Plugins {
    public struct Privileges: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Plugins {
    public var privileges: Docker.Engine.Path.Plugins.Privileges { .init(contract: contract) }
}

extension Docker.Engine.Path.Plugins.Privileges {
    public func list(remote: String) async throws(Docker.Engine.Failure) -> [Docker.Engine.PluginPrivilege] {
        try await self.contract.plugins.privileges.list(DockerEngineContracts.API.Plugins.Privileges.Request.ListQuery(remote: remote))
    }
}
