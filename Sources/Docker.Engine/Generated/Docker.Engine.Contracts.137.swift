public import Docker_Engine_Types

extension Docker.Engine.Path.Secrets {
    public struct Create: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Secrets {
    public var create: Docker.Engine.Path.Secrets.Create { .init(contract: contract) }
}

extension Docker.Engine.Path.Secrets.Create {
    public func create(
        name: String? = nil,
        labels: [String: String]? = nil,
        data: String? = nil,
        driver: Docker.Engine.Driver? = nil,
        templating: Docker.Engine.Driver? = nil
    ) async throws(Docker.Engine.Failure) -> Docker.Engine.IDResponse {
        try await self.contract.secrets.create.create(DockerEngineContracts.API.Secrets.Create.Request.Create(name: name, labels: labels, data: data, driver: driver, templating: templating))
    }
}
