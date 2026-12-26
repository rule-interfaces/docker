public import Docker_Engine_Types

extension Docker.Engine.Path.Images {
    public struct Json: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Images {
    public var json: Docker.Engine.Path.Images.Json { .init(contract: contract) }
}

extension Docker.Engine.Path.Images.Json {
    public func list(
        all: Bool? = nil,
        filters: String? = nil,
        sharedSize: Bool? = nil,
        digests: Bool? = nil,
        manifests: Bool? = nil,
        identity: Bool? = nil
    ) async throws(Docker.Engine.Failure) -> [Docker.Engine.ImageSummary] {
        try await self.contract.images.json.list(
            DockerEngineContracts.API.Images.Json.Request.ListQuery(all: all, filters: filters, sharedSize: sharedSize, digests: digests, manifests: manifests, identity: identity)
        )
    }
}
