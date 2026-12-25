extension Docker.Engine.Path {
    public struct Events: Sendable {
        let contract: Docker.Engine.API
        public func get(since: String? = nil, until: String? = nil, filters: String? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.EventMessage {
            try await self.contract.events.get(Docker.Engine.API.Events.Request.GetQuery(since: since, until: until, filters: filters))
        }
    }
}
