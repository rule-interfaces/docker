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

extension DockerEngineContracts.API.Images {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DockerEngineContracts.API.Images.Search.Request.ListQuery) async throws(Docker.Engine.Failure) -> [DockerEngineContracts.API.Images.Search.Reply.List]
        }
    }
}

extension DockerEngineContracts.API.Images.Search: HTTP.Interface {}

extension DockerEngineContracts.API.Images.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/images/search"
        HTTP.Query.form(DockerEngineContracts.API.Images.Search.Request.ListQuery.self)
    }
}

extension DockerEngineContracts.API.Images.Search {
    public enum Request {}
}

extension DockerEngineContracts.API.Images.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var term: String
        public var limit: Int64?
        public var filters: String?

        public init(term: String, limit: Int64? = nil, filters: String? = nil) {
            self.term = term
            self.limit = limit
            self.filters = filters
        }
    }
}

extension DockerEngineContracts.API.Images.Search {
    public enum Reply {}
}

extension DockerEngineContracts.API.Images.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var isOfficial: Bool?
        public var isAutomated: Bool?
        public var name: String?
        public var starCount: Int64?

        public init(description: String? = nil, isOfficial: Bool? = nil, isAutomated: Bool? = nil, name: String? = nil, starCount: Int64? = nil) {
            self.description = description
            self.isOfficial = isOfficial
            self.isAutomated = isAutomated
            self.name = name
            self.starCount = starCount
        }
    }
}
