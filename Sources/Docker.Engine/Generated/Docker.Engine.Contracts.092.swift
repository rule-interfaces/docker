public import Byte
public import Docker_Engine_Types

extension Docker.Engine.Path.Images.Item {
    public struct Get: Sendable {
        package let contract: DockerEngineContracts.API
        package let name: String
    }
}

extension Docker.Engine.Path.Images.Item {
    public var get: Docker.Engine.Path.Images.Item.Get { .init(contract: contract, name: name) }
}

extension Docker.Engine.Path.Images.Item.Get {
    public func get(platform: [String]? = nil) async throws(Docker.Engine.Failure) -> [Byte] {
        try await self.contract.images.get.get(name: self.name, DockerEngineContracts.API.Images.Get.Request.GetNameQuery(platform: platform))
    }
}
