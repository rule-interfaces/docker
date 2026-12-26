public import Docker_Engine_Types

extension Docker.Engine.Path.Networks {
    public struct Item: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Networks {
    public func callAsFunction(_ id: String) -> Docker.Engine.Path.Networks.Item { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Networks.Item {
    public func get(verbose: Bool? = nil, scope: String? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.NetworkInspect {
        try await self.contract.networks.get(id: self.id, DockerEngineContracts.API.Networks.Request.GetQuery(verbose: verbose, scope: scope))
    }

    public func delete() async throws(Docker.Engine.Failure) { try await self.contract.networks.delete(id: self.id) }

    public func connect(container: String, endpointConfig: Docker.Engine.EndpointSettings? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.networks.connect(id: self.id, DockerEngineContracts.API.Networks.Request.Connect(container: container, endpointConfig: endpointConfig))
    }

    public func disconnect(container: String, force: Bool? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.networks.disconnect(id: self.id, DockerEngineContracts.API.Networks.Request.Disconnect(container: container, force: force))
    }
}
