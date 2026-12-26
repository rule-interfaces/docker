public import Docker_Engine_Types

extension Docker.Engine.Path.Containers.Item {
    public struct Export: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Containers.Item {
    public var export: Docker.Engine.Path.Containers.Item.Export { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Containers.Item.Export {
    public func get() async throws(Docker.Engine.Failure) { try await self.contract.containers.export.get(id: self.id) }
}
