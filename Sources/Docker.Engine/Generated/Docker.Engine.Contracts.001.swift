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

extension DockerEngineContracts.API.Containers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Json: Json.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DockerEngineContracts.API.Containers.Json.Request.ListQuery) async throws(Docker.Engine.Failure) -> [Docker.Engine.ContainerSummary]
            func get(id: String, _ query: DockerEngineContracts.API.Containers.Json.Request.GetQuery) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerInspectResponse
        }
    }
}

extension DockerEngineContracts.API.Containers.Json: HTTP.Interface {}

extension DockerEngineContracts.API.Containers.Json.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/containers/json"
        HTTP.Query.form(DockerEngineContracts.API.Containers.Json.Request.ListQuery.self)
    }
}

extension DockerEngineContracts.API.Containers.Json.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/containers"
        \.id
        "json"
        HTTP.Query.form(DockerEngineContracts.API.Containers.Json.Request.GetQuery.self)
    }
}

extension DockerEngineContracts.API.Containers.Json {
    public enum Request {}
}

extension DockerEngineContracts.API.Containers.Json.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var all: Bool?
        public var limit: Int64?
        public var size: Bool?
        public var filters: String?

        public init(all: Bool? = nil, limit: Int64? = nil, size: Bool? = nil, filters: String? = nil) {
            self.all = all
            self.limit = limit
            self.size = size
            self.filters = filters
        }
    }
}

extension DockerEngineContracts.API.Containers.Json.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var size: Bool?

        public init(size: Bool? = nil) {
            self.size = size
        }
    }
}
