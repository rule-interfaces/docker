public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Services: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var services: Docker.Engine.Path.Services { .init(contract: contract) }
}

extension Docker.Engine.Path.Services {
    public func list(filters: String? = nil, status: Bool? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.Service] {
        try await self.contract.services.list(DockerEngineContracts.API.Services.Request.ListQuery(filters: filters, status: status))
    }
}
