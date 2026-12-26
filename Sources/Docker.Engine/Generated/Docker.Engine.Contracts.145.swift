public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Session: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var session: Docker.Engine.Path.Session { .init(contract: contract) }
}

extension Docker.Engine.Path.Session {
    public func create() async throws(Docker.Engine.Failure) { try await self.contract.session.create() }
}
