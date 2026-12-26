public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Commit: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var commit: Docker.Engine.Path.Commit { .init(contract: contract) }
}

extension Docker.Engine.Path.Commit {
    public func create(
        _ query: DockerEngineContracts.API.Commit.Request.CreateQuery,
        _ request: DockerEngineContracts.API.Commit.Request.Create
    ) async throws(Docker.Engine.Failure) -> Docker.Engine.IDResponse {
        try await self.contract.commit.create(query, request)
    }
}
