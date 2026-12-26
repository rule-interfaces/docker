public import Byte
public import Docker_Engine_Types

extension Docker.Engine.Path.Plugins {
    public struct Create: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Plugins {
    public var create: Docker.Engine.Path.Plugins.Create { .init(contract: contract) }
}

extension Docker.Engine.Path.Plugins.Create {
    public func create(_ query: DockerEngineContracts.API.Plugins.Create.Request.CreateQuery, _ request: [Byte]) async throws(Docker.Engine.Failure) {
        try await self.contract.plugins.create.create(query, request)
    }
}
