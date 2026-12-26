public import Docker_Engine_Types

extension Docker.Engine.Path.Containers.Item {
    public struct Top: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Containers.Item {
    public var top: Docker.Engine.Path.Containers.Item.Top { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Containers.Item.Top {
    public func get(psArgs: String? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerTopResponse {
        try await self.contract.containers.top.get(id: self.id, DockerEngineContracts.API.Containers.Top.Request.GetQuery(psArgs: psArgs))
    }
}
