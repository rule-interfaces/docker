public import Docker_Engine_Types

extension Docker.Engine.Path.Configs {
    public struct Create: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Configs {
    public var create: Docker.Engine.Path.Configs.Create { .init(contract: contract) }
}

extension Docker.Engine.Path.Configs.Create {
    public func create(
        name: String? = nil,
        labels: [String: String]? = nil,
        data: String? = nil,
        templating: Docker.Engine.Driver? = nil
    ) async throws(Docker.Engine.Failure) -> Docker.Engine.IDResponse {
        try await self.contract.configs.create.create(DockerEngineContracts.API.Configs.Create.Request.Create(name: name, labels: labels, data: data, templating: templating))
    }
}
