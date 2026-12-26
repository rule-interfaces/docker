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
    public struct Images: Images.Interface, Sendable {
        public protocol Interface {
            var json: DockerEngineContracts.API.Images.Json { get }
            var create: DockerEngineContracts.API.Images.Create { get }
            var attestations: DockerEngineContracts.API.Images.Attestations { get }
            var history: DockerEngineContracts.API.Images.History { get }
            var search: DockerEngineContracts.API.Images.Search { get }
            var prune: DockerEngineContracts.API.Images.Prune { get }
            var get: DockerEngineContracts.API.Images.Get { get }
            var load: DockerEngineContracts.API.Images.Load { get }
            func push(name: String, _ query: DockerEngineContracts.API.Images.Request.PushQuery, _ headers: DockerEngineContracts.API.Images.Request.PushHeaders) async throws(Docker.Engine.Failure)
            func tag(name: String, _ query: DockerEngineContracts.API.Images.Request.TagQuery) async throws(Docker.Engine.Failure)
            func delete(name: String, _ query: DockerEngineContracts.API.Images.Request.DeleteQuery) async throws(Docker.Engine.Failure) -> [Docker.Engine.ImageDeleteResponseItem]
        }
    }
}

extension DockerEngineContracts.API.Images: HTTP.Interface {}

extension DockerEngineContracts.API.Images.Push: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/images"
        \.name
        "push"
        HTTP.Query.form(DockerEngineContracts.API.Images.Request.PushQuery.self)
        HTTP.Header.record(DockerEngineContracts.API.Images.Request.PushHeaders.self)
    }
}

extension DockerEngineContracts.API.Images.Tag: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/images"
        \.name
        "tag"
        HTTP.Query.form(DockerEngineContracts.API.Images.Request.TagQuery.self)
    }
}

extension DockerEngineContracts.API.Images.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1.56/images"
        \.name
        HTTP.Query.form(DockerEngineContracts.API.Images.Request.DeleteQuery.self)
    }
}

extension DockerEngineContracts.API.Images {
    public enum Request {}
}

extension DockerEngineContracts.API.Images.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PushQuery: Hashable, Sendable, Form.Coded {
        public var tag: String?
        public var platform: String?

        public init(tag: String? = nil, platform: String? = nil) {
            self.tag = tag
            self.platform = platform
        }
    }
}

extension DockerEngineContracts.API.Images.Request {
    public struct PushHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRegistryAuth: String

        public init(xRegistryAuth: String) {
            self.xRegistryAuth = xRegistryAuth
        }
    }
}

extension DockerEngineContracts.API.Images.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TagQuery: Hashable, Sendable, Form.Coded {
        public var repo: String?
        public var tag: String?

        public init(repo: String? = nil, tag: String? = nil) {
            self.repo = repo
            self.tag = tag
        }
    }
}

extension DockerEngineContracts.API.Images.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?
        public var noprune: Bool?
        public var platforms: [String]?

        public init(force: Bool? = nil, noprune: Bool? = nil, platforms: [String]? = nil) {
            self.force = force
            self.noprune = noprune
            self.platforms = platforms
        }
    }
}

extension DockerEngineContracts.API.Images.Request.PushHeaders {
    public static var names: [String] { ["X-Registry-Auth"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRegistryAuth: values.xRegistryAuth)
    }

    public var values: Values { .init(xRegistryAuth: xRegistryAuth) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DockerEngineContracts.API.Images.Request.PushHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Registry-Auth")
        public var xRegistryAuth: String

        public init(xRegistryAuth: String) {
            self.xRegistryAuth = xRegistryAuth
        }
    }
}
