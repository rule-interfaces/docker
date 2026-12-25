extension Docker.Engine.Path {
    public struct Auth: Sendable {
        let contract: Docker.Engine.API
        public func create(username: String? = nil, password: String? = nil, serveraddress: String? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.AuthResponse {
            try await self.contract.auth.create(Docker.Engine.API.Auth.Request.Create(username: username, password: password, serveraddress: serveraddress))
        }
    }
}
