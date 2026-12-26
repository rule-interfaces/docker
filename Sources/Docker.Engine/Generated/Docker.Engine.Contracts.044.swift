import Coder_Macros
public import Docker_Engine_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension DockerEngineContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Plugins: Plugins.Interface, Sendable {
        public protocol Interface {
            var privileges: DockerEngineContracts.API.Plugins.Privileges { get }
            var pull: DockerEngineContracts.API.Plugins.Pull { get }
            var json: DockerEngineContracts.API.Plugins.Json { get }
            var create: DockerEngineContracts.API.Plugins.Create { get }
            func list(_ query: DockerEngineContracts.API.Plugins.Request.ListQuery) async throws(Docker.Engine.Failure) -> [Docker.Engine.Plugin]
            func delete(name: String, _ query: DockerEngineContracts.API.Plugins.Request.DeleteQuery) async throws(Docker.Engine.Failure) -> Docker.Engine.Plugin
            func enable(name: String, _ query: DockerEngineContracts.API.Plugins.Request.EnableQuery) async throws(Docker.Engine.Failure)
            func disable(name: String, _ query: DockerEngineContracts.API.Plugins.Request.DisableQuery) async throws(Docker.Engine.Failure)
            func upgrade(
                name: String,
                _ query: DockerEngineContracts.API.Plugins.Request.UpgradeQuery,
                _ headers: DockerEngineContracts.API.Plugins.Request.UpgradeHeaders,
                _ request: [Docker.Engine.PluginPrivilege]
            ) async throws(Docker.Engine.Failure)
            func push(name: String) async throws(Docker.Engine.Failure)
            func set(name: String, _ request: [String]) async throws(Docker.Engine.Failure)
        }
    }
}

extension DockerEngineContracts.API.Plugins: HTTP.Interface {}

extension DockerEngineContracts.API.Plugins.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/plugins"
        HTTP.Query.form(DockerEngineContracts.API.Plugins.Request.ListQuery.self)
    }
}

extension DockerEngineContracts.API.Plugins.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1.56/plugins"
        \.name
        HTTP.Query.form(DockerEngineContracts.API.Plugins.Request.DeleteQuery.self)
    }
}

extension DockerEngineContracts.API.Plugins.Enable: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/plugins"
        \.name
        "enable"
        HTTP.Query.form(DockerEngineContracts.API.Plugins.Request.EnableQuery.self)
    }
}

extension DockerEngineContracts.API.Plugins.Disable: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/plugins"
        \.name
        "disable"
        HTTP.Query.form(DockerEngineContracts.API.Plugins.Request.DisableQuery.self)
    }
}

extension DockerEngineContracts.API.Plugins.Upgrade: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/plugins"
        \.name
        "upgrade"
        HTTP.Query.form(DockerEngineContracts.API.Plugins.Request.UpgradeQuery.self)
        HTTP.Header.record(DockerEngineContracts.API.Plugins.Request.UpgradeHeaders.self)
        HTTP.Body.json([Docker.Engine.PluginPrivilege].self)
    }
}

extension DockerEngineContracts.API.Plugins.Push: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/plugins"
        \.name
        "push"
    }
}

extension DockerEngineContracts.API.Plugins.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/plugins"
        \.name
        "set"
        HTTP.Body.json([String].self)
    }
}

extension DockerEngineContracts.API.Plugins {
    public enum Request {}
}

extension DockerEngineContracts.API.Plugins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filters: String?

        public init(filters: String? = nil) {
            self.filters = filters
        }
    }
}

extension DockerEngineContracts.API.Plugins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension DockerEngineContracts.API.Plugins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct EnableQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int64?

        public init(timeout: Int64? = nil) {
            self.timeout = timeout
        }
    }
}

extension DockerEngineContracts.API.Plugins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DisableQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension DockerEngineContracts.API.Plugins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpgradeQuery: Hashable, Sendable, Form.Coded {
        public var remote: String

        public init(remote: String) {
            self.remote = remote
        }
    }
}

extension DockerEngineContracts.API.Plugins.Request {
    public struct UpgradeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRegistryAuth: String?

        public init(xRegistryAuth: String? = nil) {
            self.xRegistryAuth = xRegistryAuth
        }
    }
}

extension DockerEngineContracts.API.Plugins.Request.UpgradeHeaders {
    public static var names: [String] { ["X-Registry-Auth"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRegistryAuth: values.xRegistryAuth)
    }

    public var values: Values { .init(xRegistryAuth: xRegistryAuth) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DockerEngineContracts.API.Plugins.Request.UpgradeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Registry-Auth")
        public var xRegistryAuth: String?

        public init(xRegistryAuth: String? = nil) {
            self.xRegistryAuth = xRegistryAuth
        }
    }
}
