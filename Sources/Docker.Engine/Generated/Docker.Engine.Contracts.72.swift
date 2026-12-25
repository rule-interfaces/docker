extension Docker.Engine.Path {
    public struct Version: Sendable {
        let contract: Docker.Engine.API
        public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.SystemVersion { try await self.contract.version.get() }
    }
}
