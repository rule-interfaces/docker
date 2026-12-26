public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Volumes: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var volumes: Docker.Engine.Path.Volumes { .init(contract: contract) }
}

extension Docker.Engine.Path.Volumes {
    public func get(filters: String? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.VolumeListResponse {
        try await self.contract.volumes.get(DockerEngineContracts.API.Volumes.Request.GetQuery(filters: filters))
    }
}
