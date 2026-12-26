public import Docker_Engine_Types
public import HTTP
public import HTTP_Router_Reply

extension Docker.Engine.Path {
    public struct Auth: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var auth: Docker.Engine.Path.Auth { .init(contract: contract) }
}

extension Docker.Engine.Path.Auth {
    public func create(username: String? = nil, password: String? = nil, serveraddress: String? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.AuthResponse? {
        try await self.contract.auth.create(DockerEngineContracts.API.Auth.Request.Create(username: username, password: password, serveraddress: serveraddress)).body
    }

    public func createReply(
        username: String? = nil,
        password: String? = nil,
        serveraddress: String? = nil
    ) async throws(Docker.Engine.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Docker.Engine.AuthResponse?> {
        try await self.contract.auth.create(DockerEngineContracts.API.Auth.Request.Create(username: username, password: password, serveraddress: serveraddress))
    }
}
