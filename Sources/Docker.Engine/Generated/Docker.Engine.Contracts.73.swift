extension Docker.Engine.Path {
    public struct Ping: Sendable {
        let contract: Docker.Engine.API
        public func get() async throws(Docker.Engine.Failure) -> String { try await self.contract.ping.get() }
        public func head() async throws(Docker.Engine.Failure) { try await self.contract.ping.head() }
    }
}
