public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Secrets: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var secrets: Docker.Engine.Path.Secrets { .init(contract: contract) }
}

extension Docker.Engine.Path.Secrets {
    public func list(filters: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.Secret] {
        try await self.contract.secrets.list(DockerEngineContracts.API.Secrets.Request.ListQuery(filters: filters))
    }
}
