import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Docker.Engine.API.Plugins {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pull: Pull.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: Docker.Engine.API.Plugins.Pull.Request.CreateQuery,
                _ headers: Docker.Engine.API.Plugins.Pull.Request.CreateHeaders,
                _ request: [Docker.Engine.PluginPrivilege]
            ) async throws(Docker.Engine.Failure)
        }
    }
}

extension Docker.Engine.API.Plugins.Pull: HTTP.Interface {}

extension Docker.Engine.API.Plugins.Pull.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/plugins/pull"
        HTTP.Query.form(Docker.Engine.API.Plugins.Pull.Request.CreateQuery.self)
        HTTP.Header.record(Docker.Engine.API.Plugins.Pull.Request.CreateHeaders.self)
        HTTP.Body.json([Docker.Engine.PluginPrivilege].self)
    }
}

extension Docker.Engine.API.Plugins.Pull {
    public enum Request {}
}

extension Docker.Engine.API.Plugins.Pull.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var remote: String
        public var name: String?

        public init(remote: String, name: String? = nil) {
            self.remote = remote
            self.name = name
        }
    }
}

extension Docker.Engine.API.Plugins.Pull.Request {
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
