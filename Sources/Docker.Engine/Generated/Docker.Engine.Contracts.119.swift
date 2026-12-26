public import Docker_Engine_Types

extension Docker.Engine.Path.Plugins.Item {
    public struct Json: Sendable {
        package let contract: DockerEngineContracts.API
        package let name: String
    }
}

extension Docker.Engine.Path.Plugins.Item {
    public var json: Docker.Engine.Path.Plugins.Item.Json { .init(contract: contract, name: name) }
}

extension Docker.Engine.Path.Plugins.Item.Json {
    public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Plugin { try await self.contract.plugins.json.get(name: self.name) }
}
