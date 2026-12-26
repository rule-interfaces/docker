public import Docker_Engine_Types

extension Docker.Engine.Path.Secrets {
    public struct Item: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Secrets {
    public func callAsFunction(_ id: String) -> Docker.Engine.Path.Secrets.Item { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Secrets.Item {
    public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Secret { try await self.contract.secrets.get(id: self.id) }

    public func delete() async throws(Docker.Engine.Failure) { try await self.contract.secrets.delete(id: self.id) }

    public func update(_ query: DockerEngineContracts.API.Secrets.Request.UpdateQuery, _ request: DockerEngineContracts.API.Secrets.Request.Update) async throws(Docker.Engine.Failure) {
        try await self.contract.secrets.update(id: self.id, query, request)
    }
}
