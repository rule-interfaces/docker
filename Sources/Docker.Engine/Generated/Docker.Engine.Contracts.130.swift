public import Docker_Engine_Types

extension Docker.Engine.Path.Services {
    public struct Create: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Services {
    public var create: Docker.Engine.Path.Services.Create { .init(contract: contract) }
}

extension Docker.Engine.Path.Services.Create {
    public func create(
        _ headers: DockerEngineContracts.API.Services.Create.Request.CreateHeaders,
        _ request: DockerEngineContracts.API.Services.Create.Request.Create
    ) async throws(Docker.Engine.Failure) -> Docker.Engine.ServiceCreateResponse {
        try await self.contract.services.create.create(headers, request)
    }
}
