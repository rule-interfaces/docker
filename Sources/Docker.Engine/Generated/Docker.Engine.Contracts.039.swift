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

extension DockerEngineContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Networks: Networks.Interface, Sendable {
        public protocol Interface {
            var create: DockerEngineContracts.API.Networks.Create { get }
            var prune: DockerEngineContracts.API.Networks.Prune { get }
            func list(_ query: DockerEngineContracts.API.Networks.Request.ListQuery) async throws(Docker.Engine.Failure) -> [Docker.Engine.NetworkSummary]
            func get(id: String, _ query: DockerEngineContracts.API.Networks.Request.GetQuery) async throws(Docker.Engine.Failure) -> Docker.Engine.NetworkInspect
            func delete(id: String) async throws(Docker.Engine.Failure)
            func connect(id: String, _ request: DockerEngineContracts.API.Networks.Request.Connect) async throws(Docker.Engine.Failure)
            func disconnect(id: String, _ request: DockerEngineContracts.API.Networks.Request.Disconnect) async throws(Docker.Engine.Failure)
        }
    }
}

extension DockerEngineContracts.API.Networks: HTTP.Interface {}

extension DockerEngineContracts.API.Networks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/networks"
        HTTP.Query.form(DockerEngineContracts.API.Networks.Request.ListQuery.self)
    }
}

extension DockerEngineContracts.API.Networks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/networks"
        \.id
        HTTP.Query.form(DockerEngineContracts.API.Networks.Request.GetQuery.self)
    }
}

extension DockerEngineContracts.API.Networks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1.56/networks"
        \.id
    }
}

extension DockerEngineContracts.API.Networks.Connect: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/networks"
        \.id
        "connect"
        HTTP.Body.json(DockerEngineContracts.API.Networks.Request.Connect.self)
    }
}

extension DockerEngineContracts.API.Networks.Disconnect: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/networks"
        \.id
        "disconnect"
        HTTP.Body.json(DockerEngineContracts.API.Networks.Request.Disconnect.self)
    }
}

extension DockerEngineContracts.API.Networks {
    public enum Request {}
}

extension DockerEngineContracts.API.Networks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filters: String?

        public init(filters: String? = nil) {
            self.filters = filters
        }
    }
}

extension DockerEngineContracts.API.Networks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var verbose: Bool?
        public var scope: String?

        public init(verbose: Bool? = nil, scope: String? = nil) {
            self.verbose = verbose
            self.scope = scope
        }
    }
}

extension DockerEngineContracts.API.Networks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connect: Hashable, Sendable, JSON.Coded {
        @Named("Container")
        public var container: String
        @Named("EndpointConfig")
        public var endpointConfig: Docker.Engine.EndpointSettings?

        public init(container: String, endpointConfig: Docker.Engine.EndpointSettings? = nil) {
            self.container = container
            self.endpointConfig = endpointConfig
        }
    }
}

extension DockerEngineContracts.API.Networks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Disconnect: Hashable, Sendable, JSON.Coded {
        @Named("Container")
        public var container: String
        @Named("Force")
        public var force: Bool?

        public init(container: String, force: Bool? = nil) {
            self.container = container
            self.force = force
        }
    }
}
