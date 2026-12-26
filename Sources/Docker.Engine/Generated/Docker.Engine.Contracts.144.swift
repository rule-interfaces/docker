public import Docker_Engine_Types

extension Docker.Engine.Path.Distribution.Item {
    public struct Json: Sendable {
        package let contract: DockerEngineContracts.API
        package let name: String
    }
}

extension Docker.Engine.Path.Distribution.Item {
    public var json: Docker.Engine.Path.Distribution.Item.Json { .init(contract: contract, name: name) }
}

extension Docker.Engine.Path.Distribution.Item.Json {
    public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.DistributionInspect { try await self.contract.distribution.json.get(name: self.name) }
}
