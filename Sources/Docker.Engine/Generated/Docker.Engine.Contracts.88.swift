extension Docker.Engine.Path {
    public struct Session: Sendable {
        let contract: Docker.Engine.API
        public func create() async throws(Docker.Engine.Failure) { try await self.contract.session.create() }
    }
}
