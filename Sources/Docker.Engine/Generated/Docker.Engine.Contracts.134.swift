public import Docker_Engine_Types

extension Docker.Engine.Path.Tasks {
    public struct Item: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Tasks {
    public func callAsFunction(_ id: String) -> Docker.Engine.Path.Tasks.Item { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Tasks.Item {
    public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Task { try await self.contract.tasks.get(id: self.id) }
}
