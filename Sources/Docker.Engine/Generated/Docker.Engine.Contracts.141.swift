public import Docker_Engine_Types

extension Docker.Engine.Path.Configs {
    public struct Item: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Configs {
    public func callAsFunction(_ id: String) -> Docker.Engine.Path.Configs.Item { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Configs.Item {
    public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Config { try await self.contract.configs.get(id: self.id) }

    public func delete() async throws(Docker.Engine.Failure) { try await self.contract.configs.delete(id: self.id) }

    public func update(_ query: DockerEngineContracts.API.Configs.Request.UpdateQuery, _ request: DockerEngineContracts.API.Configs.Request.Update) async throws(Docker.Engine.Failure) {
        try await self.contract.configs.update(id: self.id, query, request)
    }
}
