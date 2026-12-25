extension Docker.Engine.Path {
    public struct Commit: Sendable {
        let contract: Docker.Engine.API
        public func create(_ query: Docker.Engine.API.Commit.Request.CreateQuery, _ request: Docker.Engine.API.Commit.Request.Create) async throws(Docker.Engine.Failure) -> Docker.Engine.IDResponse {
            try await self.contract.commit.create(query, request)
        }
    }
}
