extension Docker.Engine.Path {
    public struct Info: Sendable {
        let contract: Docker.Engine.API
        public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.SystemInfo { try await self.contract.info.get() }
    }
}
