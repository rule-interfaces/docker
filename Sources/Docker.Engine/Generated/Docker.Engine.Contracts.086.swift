public import Byte
public import Docker_Engine_Types

extension Docker.Engine.Path.Images {
    public struct Get: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Images {
    public var get: Docker.Engine.Path.Images.Get { .init(contract: contract) }
}

extension Docker.Engine.Path.Images.Get {
    public func get(names: [String]? = nil, platform: [String]? = nil) async throws(Docker.Engine.Failure) -> [Byte] {
        try await self.contract.images.get.get(DockerEngineContracts.API.Images.Get.Request.GetQuery(names: names, platform: platform))
    }
}
