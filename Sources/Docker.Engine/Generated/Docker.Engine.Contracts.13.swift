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

extension Docker.Engine.API.Images {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Json: Json.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Docker.Engine.API.Images.Json.Request.ListQuery) async throws(Docker.Engine.Failure) -> [Docker.Engine.ImageSummary]
            func get(name: String, _ query: Docker.Engine.API.Images.Json.Request.GetQuery) async throws(Docker.Engine.Failure) -> Docker.Engine.ImageInspect
        }
    }
}

extension Docker.Engine.API.Images.Json: HTTP.Interface {}

extension Docker.Engine.API.Images.Json.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/images/json"
        HTTP.Query.form(Docker.Engine.API.Images.Json.Request.ListQuery.self)
    }
}

extension Docker.Engine.API.Images.Json.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/images"
        \.name
        "json"
        HTTP.Query.form(Docker.Engine.API.Images.Json.Request.GetQuery.self)
    }
}

extension Docker.Engine.API.Images.Json {
    public enum Request {}
}

extension Docker.Engine.API.Images.Json.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var all: Bool?
        public var filters: String?
        @Named("shared-size")
        public var sharedSize: Bool?
        public var digests: Bool?
        public var manifests: Bool?
        public var identity: Bool?

        public init(all: Bool? = nil, filters: String? = nil, sharedSize: Bool? = nil, digests: Bool? = nil, manifests: Bool? = nil, identity: Bool? = nil) {
            self.all = all
            self.filters = filters
            self.sharedSize = sharedSize
            self.digests = digests
            self.manifests = manifests
            self.identity = identity
        }
    }
}

extension Docker.Engine.API.Images.Json.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var manifests: Bool?
        public var platform: String?

        public init(manifests: Bool? = nil, platform: String? = nil) {
            self.manifests = manifests
            self.platform = platform
        }
    }
}
