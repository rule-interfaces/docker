public import Docker_Engine_Types

extension Docker.Engine.Path.Containers {
    public struct Json: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Containers {
    public var json: Docker.Engine.Path.Containers.Json { .init(contract: contract) }
}

extension Docker.Engine.Path.Containers.Json {
    public func list(all: Bool? = nil, limit: Int64? = nil, size: Bool? = nil, filters: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.ContainerSummary] {
        try await self.contract.containers.json.list(DockerEngineContracts.API.Containers.Json.Request.ListQuery(all: all, limit: limit, size: size, filters: filters))
    }
}
