public import Docker_Engine_Types

extension Docker.Engine.Path.Services {
    public struct Item: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Services {
    public func callAsFunction(_ id: String) -> Docker.Engine.Path.Services.Item { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Services.Item {
    public func get(insertDefaults: Bool? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.Service {
        try await self.contract.services.get(id: self.id, DockerEngineContracts.API.Services.Request.GetQuery(insertDefaults: insertDefaults))
    }

    public func delete() async throws(Docker.Engine.Failure) { try await self.contract.services.delete(id: self.id) }

    public func update(
        _ query: DockerEngineContracts.API.Services.Request.UpdateQuery,
        _ headers: DockerEngineContracts.API.Services.Request.UpdateHeaders,
        _ request: DockerEngineContracts.API.Services.Request.Update
    ) async throws(Docker.Engine.Failure) -> Docker.Engine.ServiceUpdateResponse {
        try await self.contract.services.update(id: self.id, query, headers, request)
    }
}
