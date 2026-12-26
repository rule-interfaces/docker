public import Docker_Engine_Types

extension Docker.Engine.Path.Images.Item {
    public struct History: Sendable {
        package let contract: DockerEngineContracts.API
        package let name: String
    }
}

extension Docker.Engine.Path.Images.Item {
    public var history: Docker.Engine.Path.Images.Item.History { .init(contract: contract, name: name) }
}

extension Docker.Engine.Path.Images.Item.History {
    public func list(platform: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.ImageHistoryResponseItem] {
        try await self.contract.images.history.list(name: self.name, DockerEngineContracts.API.Images.History.Request.ListQuery(platform: platform))
    }
}
