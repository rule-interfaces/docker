public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Docker.Engine.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Docker.Engine.API.Auth.Request.Create) async throws(Docker.Engine.Failure) -> Docker.Engine.AuthResponse
        }
    }
}

extension Docker.Engine.API.Auth: HTTP.Interface {}

extension Docker.Engine.API.Auth.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/auth"
        HTTP.Body.json(Docker.Engine.API.Auth.Request.Create.self)
    }
}

extension Docker.Engine.API.Auth {
    public enum Request {}
}

extension Docker.Engine.API.Auth.Request {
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
