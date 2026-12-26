public import Docker_Engine_Types

extension Docker.Engine.Path.Exec.Item {
    public struct Json: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Exec.Item {
    public var json: Docker.Engine.Path.Exec.Item.Json { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Exec.Item.Json {
    public func get() async throws(Docker.Engine.Failure) -> DockerEngineContracts.API.Exec.Json.Reply.Get { try await self.contract.exec.json.get(id: self.id) }
}
