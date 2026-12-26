import Coder_Macros
public import Docker_Engine_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DockerEngineContracts.API.Networks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prune: Prune.Interface, Sendable {
        public protocol Interface {
            func create(_ query: DockerEngineContracts.API.Networks.Prune.Request.CreateQuery) async throws(Docker.Engine.Failure) -> DockerEngineContracts.API.Networks.Prune.Reply.Create
        }
    }
}

extension DockerEngineContracts.API.Networks.Prune: HTTP.Interface {}

extension DockerEngineContracts.API.Networks.Prune.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/networks/prune"
        HTTP.Query.form(DockerEngineContracts.API.Networks.Prune.Request.CreateQuery.self)
    }
}

extension DockerEngineContracts.API.Networks.Prune {
    public enum Request {}
}

extension DockerEngineContracts.API.Networks.Prune.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var filters: String?

        public init(filters: String? = nil) {
            self.filters = filters
        }
    }
}

extension DockerEngineContracts.API.Networks.Prune {
    public enum Reply {}
}

extension DockerEngineContracts.API.Networks.Prune.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("NetworksDeleted")
        public var networksDeleted: [String]?

        public init(networksDeleted: [String]? = nil) {
            self.networksDeleted = networksDeleted
        }
    }
}
