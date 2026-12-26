public import Docker_Engine_Types

extension Docker.Engine.Path.Containers.Item {
    public struct Json: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Containers.Item {
    public var json: Docker.Engine.Path.Containers.Item.Json { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Containers.Item.Json {
    public func get(size: Bool? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerInspectResponse {
        try await self.contract.containers.json.get(id: self.id, DockerEngineContracts.API.Containers.Json.Request.GetQuery(size: size))
    }
}
