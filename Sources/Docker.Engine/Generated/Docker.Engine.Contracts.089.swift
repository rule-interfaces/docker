public import Docker_Engine_Types

extension Docker.Engine.Path.Images.Item {
    public struct Json: Sendable {
        package let contract: DockerEngineContracts.API
        package let name: String
    }
}

extension Docker.Engine.Path.Images.Item {
    public var json: Docker.Engine.Path.Images.Item.Json { .init(contract: contract, name: name) }
}

extension Docker.Engine.Path.Images.Item.Json {
    public func get(manifests: Bool? = nil, platform: String? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.ImageInspect {
        try await self.contract.images.json.get(name: self.name, DockerEngineContracts.API.Images.Json.Request.GetQuery(manifests: manifests, platform: platform))
    }
}
