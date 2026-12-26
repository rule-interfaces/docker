public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Version: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var version: Docker.Engine.Path.Version { .init(contract: contract) }
}

extension Docker.Engine.Path.Version {
    public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.SystemVersion { try await self.contract.version.get() }
}
