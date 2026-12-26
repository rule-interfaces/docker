public import Byte
public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Build: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var build: Docker.Engine.Path.Build { .init(contract: contract) }
}

extension Docker.Engine.Path.Build {
    public func create(
        _ query: DockerEngineContracts.API.Build.Request.CreateQuery,
        _ headers: DockerEngineContracts.API.Build.Request.CreateHeaders,
        _ request: [Byte]
    ) async throws(Docker.Engine.Failure) {
        try await self.contract.build.create(query, headers, request)
    }
}
