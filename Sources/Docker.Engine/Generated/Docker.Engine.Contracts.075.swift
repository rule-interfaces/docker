public import Docker_Engine_Types

extension Docker.Engine.Path.Containers.Item {
    public struct Changes: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Containers.Item {
    public var changes: Docker.Engine.Path.Containers.Item.Changes { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Containers.Item.Changes {
    public func list() async throws(Docker.Engine.Failure) -> [Docker.Engine.FilesystemChange] { try await self.contract.containers.changes.list(id: self.id) }
}
