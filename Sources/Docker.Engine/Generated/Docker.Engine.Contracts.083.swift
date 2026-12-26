public import Docker_Engine_Types

extension Docker.Engine.Path.Images {
    public struct Create: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Images {
    public var create: Docker.Engine.Path.Images.Create { .init(contract: contract) }
}

extension Docker.Engine.Path.Images.Create {
    public func create(
        _ query: DockerEngineContracts.API.Images.Create.Request.CreateQuery,
        _ headers: DockerEngineContracts.API.Images.Create.Request.CreateHeaders,
        _ request: String
    ) async throws(Docker.Engine.Failure) {
        try await self.contract.images.create.create(query, headers, request)
    }
}
