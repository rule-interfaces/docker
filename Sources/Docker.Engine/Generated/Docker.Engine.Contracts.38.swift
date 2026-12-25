import Coder_Macros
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

extension Docker.Engine.API.Networks {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prune: Prune.Interface, Sendable {
        public protocol Interface {
            func create(_ query: Docker.Engine.API.Networks.Prune.Request.CreateQuery) async throws(Docker.Engine.Failure) -> Docker.Engine.API.Networks.Prune.Reply.Create
        }
    }
}

extension Docker.Engine.API.Networks.Prune: HTTP.Interface {}

extension Docker.Engine.API.Networks.Prune.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/networks/prune"
        HTTP.Query.form(Docker.Engine.API.Networks.Prune.Request.CreateQuery.self)
    }
}

extension Docker.Engine.API.Networks.Prune {
    public enum Request {}
}

extension Docker.Engine.API.Networks.Prune.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var filters: String?

        public init(filters: String? = nil) {
            self.filters = filters
        }
    }
}

extension Docker.Engine.API.Networks.Prune {
    public enum Reply {}
}

extension Docker.Engine.API.Networks.Prune.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("NetworksDeleted")
        public var networksDeleted: [String]?

        public init(networksDeleted: [String]? = nil) {
            self.networksDeleted = networksDeleted
        }
    }
}
