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

extension Docker.Engine.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Volumes: Volumes.Interface, Sendable {
        public protocol Interface {
            var create: Docker.Engine.API.Volumes.Create { get }
            var prune: Docker.Engine.API.Volumes.Prune { get }
            func get(_ query: Docker.Engine.API.Volumes.Request.GetQueryQuery) async throws(Docker.Engine.Failure) -> Docker.Engine.VolumeListResponse
            func get(name: String) async throws(Docker.Engine.Failure) -> Docker.Engine.Volume
            func replace(name: String, _ query: Docker.Engine.API.Volumes.Request.ReplaceQuery, _ request: Docker.Engine.API.Volumes.Request.Replace) async throws(Docker.Engine.Failure)
            func delete(name: String, _ query: Docker.Engine.API.Volumes.Request.DeleteQuery) async throws(Docker.Engine.Failure)
        }
    }
}

extension Docker.Engine.API.Volumes: HTTP.Interface {}

extension Docker.Engine.API.Volumes.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/volumes"
        HTTP.Query.form(Docker.Engine.API.Volumes.Request.GetQueryQuery.self)
    }
}

extension Docker.Engine.API.Volumes.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/volumes"
        \.name
    }
}

extension Docker.Engine.API.Volumes.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1.56/volumes"
        \.name
        HTTP.Query.form(Docker.Engine.API.Volumes.Request.ReplaceQuery.self)
        HTTP.Body.json(Docker.Engine.API.Volumes.Request.Replace.self)
    }
}

extension Docker.Engine.API.Volumes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1.56/volumes"
        \.name
        HTTP.Query.form(Docker.Engine.API.Volumes.Request.DeleteQuery.self)
    }
}

extension Docker.Engine.API.Volumes {
    public enum Request {}
}

extension Docker.Engine.API.Volumes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var filters: String?

        public init(filters: String? = nil) {
            self.filters = filters
        }
    }
}

extension Docker.Engine.API.Volumes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}

extension Docker.Engine.API.Volumes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("Spec")
        public var spec: Docker.Engine.ClusterVolumeSpec?

        public init(spec: Docker.Engine.ClusterVolumeSpec? = nil) {
            self.spec = spec
        }
    }
}

extension Docker.Engine.API.Volumes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}
