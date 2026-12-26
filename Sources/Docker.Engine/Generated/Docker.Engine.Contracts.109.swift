public import Docker_Engine_Types

extension Docker.Engine.Path.Volumes {
    public struct Item: Sendable {
        package let contract: DockerEngineContracts.API
        package let name: String
    }
}

extension Docker.Engine.Path.Volumes {
    public func callAsFunction(_ name: String) -> Docker.Engine.Path.Volumes.Item { .init(contract: contract, name: name) }
}

extension Docker.Engine.Path.Volumes.Item {
    public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Volume { try await self.contract.volumes.get(name: self.name) }

    public func replace(_ query: DockerEngineContracts.API.Volumes.Request.ReplaceQuery, _ request: DockerEngineContracts.API.Volumes.Request.Replace) async throws(Docker.Engine.Failure) {
        try await self.contract.volumes.replace(name: self.name, query, request)
    }

    public func delete(force: Bool? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.volumes.delete(name: self.name, DockerEngineContracts.API.Volumes.Request.DeleteQuery(force: force))
    }
}
