import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Docker.Engine.API.Images {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: Docker.Engine.API.Images.Create.Request.CreateQuery,
                _ headers: Docker.Engine.API.Images.Create.Request.CreateHeaders,
                _ request: String
            ) async throws(Docker.Engine.Failure)
        }
    }
}

extension Docker.Engine.API.Images.Create: HTTP.Interface {}

extension Docker.Engine.API.Images.Create.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/images/create"
        HTTP.Query.form(Docker.Engine.API.Images.Create.Request.CreateQuery.self)
        HTTP.Header.record(Docker.Engine.API.Images.Create.Request.CreateHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Text())
    }
}

extension Docker.Engine.API.Images.Create {
    public enum Request {}
}

extension Docker.Engine.API.Images.Create.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("fromImage")
        public var fromImage: String?
        @Named("fromSrc")
        public var fromSrc: String?
        public var repo: String?
        public var tag: String?
        public var message: String?
        public var changes: [String]?
        public var platform: String?

        public init(fromImage: String? = nil, fromSrc: String? = nil, repo: String? = nil, tag: String? = nil, message: String? = nil, changes: [String]? = nil, platform: String? = nil) {
            self.fromImage = fromImage
            self.fromSrc = fromSrc
            self.repo = repo
            self.tag = tag
            self.message = message
            self.changes = changes
            self.platform = platform
        }
    }
}

extension Docker.Engine.API.Images.Create.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRegistryAuth: String?

        public init(xRegistryAuth: String? = nil) {
            self.xRegistryAuth = xRegistryAuth
        }

        public static var names: [String] { ["X-Registry-Auth"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(xRegistryAuth: values.xRegistryAuth)
        }

        public var values: Values { .init(xRegistryAuth: xRegistryAuth) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("X-Registry-Auth")
            public var xRegistryAuth: String?

            public init(xRegistryAuth: String? = nil) {
                self.xRegistryAuth = xRegistryAuth
            }
        }
    }
}
