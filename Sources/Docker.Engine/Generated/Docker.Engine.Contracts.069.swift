public import Docker_Engine_Types

extension Docker.Engine.Path.Containers {
    public struct Create: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Containers {
    public var create: Docker.Engine.Path.Containers.Create { .init(contract: contract) }
}

extension Docker.Engine.Path.Containers.Create {
    public func create(
        _ query: DockerEngineContracts.API.Containers.Create.Request.CreateQuery,
        _ request: DockerEngineContracts.API.Containers.Create.Request.Create
    ) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerCreateResponse {
        try await self.contract.containers.create.create(query, request)
    }
}
