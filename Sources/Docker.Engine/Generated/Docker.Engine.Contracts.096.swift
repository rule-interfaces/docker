public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Info: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var info: Docker.Engine.Path.Info { .init(contract: contract) }
}

extension Docker.Engine.Path.Info {
    public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.SystemInfo { try await self.contract.info.get() }
}
