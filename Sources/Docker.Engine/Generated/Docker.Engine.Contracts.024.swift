public import Docker_Engine_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DockerEngineContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DockerEngineContracts.API.Auth.Request.Create) async throws(Docker.Engine.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Docker.Engine.AuthResponse?>
        }
    }
}

extension DockerEngineContracts.API.Auth: HTTP.Interface {}

extension DockerEngineContracts.API.Auth.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/auth"
        HTTP.Body.json(DockerEngineContracts.API.Auth.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Docker.Engine.AuthResponse.Codec>>>, Docker.Engine.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Docker.Engine.AuthResponse.coder))), or: Docker.Engine.Failure.refusal)
    }
}

extension DockerEngineContracts.API.Auth {
    public enum Request {}
}

extension DockerEngineContracts.API.Auth.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var username: String?
        public var password: String?
        public var serveraddress: String?

        public init(username: String? = nil, password: String? = nil, serveraddress: String? = nil) {
            self.username = username
            self.password = password
            self.serveraddress = serveraddress
        }
    }
}
