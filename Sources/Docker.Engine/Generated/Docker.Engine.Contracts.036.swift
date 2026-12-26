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
    public struct Volumes: Volumes.Interface, Sendable {
        public protocol Interface {
            var create: DockerEngineContracts.API.Volumes.Create { get }
            var prune: DockerEngineContracts.API.Volumes.Prune { get }
            func get(_ query: DockerEngineContracts.API.Volumes.Request.GetQuery) async throws(Docker.Engine.Failure) -> Docker.Engine.VolumeListResponse
            func get(name: String) async throws(Docker.Engine.Failure) -> Docker.Engine.Volume
            func replace(
                name: String,
                _ query: DockerEngineContracts.API.Volumes.Request.ReplaceQuery,
                _ request: DockerEngineContracts.API.Volumes.Request.Replace
            ) async throws(Docker.Engine.Failure)
            func delete(name: String, _ query: DockerEngineContracts.API.Volumes.Request.DeleteQuery) async throws(Docker.Engine.Failure)
        }
    }
}

extension DockerEngineContracts.API.Volumes: HTTP.Interface {}

extension DockerEngineContracts.API.Volumes.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/volumes"
        HTTP.Query.form(DockerEngineContracts.API.Volumes.Request.GetQuery.self)
    }
}

extension DockerEngineContracts.API.Volumes.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/volumes"
        \.name
    }
}

extension DockerEngineContracts.API.Volumes.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1.56/volumes"
        \.name
        HTTP.Query.form(DockerEngineContracts.API.Volumes.Request.ReplaceQuery.self)
        HTTP.Body.json(DockerEngineContracts.API.Volumes.Request.Replace.self)
    }
}

extension DockerEngineContracts.API.Volumes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1.56/volumes"
        \.name
        HTTP.Query.form(DockerEngineContracts.API.Volumes.Request.DeleteQuery.self)
    }
}

extension DockerEngineContracts.API.Volumes {
    public enum Request {}
}

extension DockerEngineContracts.API.Volumes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var filters: String?

        public init(filters: String? = nil) {
            self.filters = filters
        }
    }
}

extension DockerEngineContracts.API.Volumes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}

extension DockerEngineContracts.API.Volumes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("Spec")
        public var spec: Docker.Engine.ClusterVolumeSpec?

        public init(spec: Docker.Engine.ClusterVolumeSpec? = nil) {
            self.spec = spec
        }
    }
}

extension DockerEngineContracts.API.Volumes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}
