public import Docker_Engine_Types

extension Docker.Engine.Path.Images.Item {
    public struct Attestations: Sendable {
        package let contract: DockerEngineContracts.API
        package let name: String
    }
}

extension Docker.Engine.Path.Images.Item {
    public var attestations: Docker.Engine.Path.Images.Item.Attestations { .init(contract: contract, name: name) }
}

extension Docker.Engine.Path.Images.Item.Attestations {
    public func list(platform: [String]? = nil, type: [String]? = nil, statement: Bool? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.AttestationStatement] {
        try await self.contract.images.attestations.list(name: self.name, DockerEngineContracts.API.Images.Attestations.Request.ListQuery(platform: platform, type: type, statement: statement))
    }
}
