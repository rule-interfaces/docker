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
    public struct Configs: Configs.Interface, Sendable {
        public protocol Interface {
            var create: Docker.Engine.API.Configs.Create { get }
            func list(_ query: Docker.Engine.API.Configs.Request.ListQuery) async throws(Docker.Engine.Failure) -> [Docker.Engine.Config]
            func get(id: String) async throws(Docker.Engine.Failure) -> Docker.Engine.Config
            func delete(id: String) async throws(Docker.Engine.Failure)
            func update(id: String, _ query: Docker.Engine.API.Configs.Request.UpdateQuery, _ request: Docker.Engine.API.Configs.Request.Update) async throws(Docker.Engine.Failure)
        }
    }
}

extension Docker.Engine.API.Configs: HTTP.Interface {}

extension Docker.Engine.API.Configs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/configs"
        HTTP.Query.form(Docker.Engine.API.Configs.Request.ListQuery.self)
    }
}

extension Docker.Engine.API.Configs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/configs"
        \.id
    }
}

extension Docker.Engine.API.Configs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1.56/configs"
        \.id
    }
}

extension Docker.Engine.API.Configs.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/configs"
        \.id
        "update"
        HTTP.Query.form(Docker.Engine.API.Configs.Request.UpdateQuery.self)
        HTTP.Body.json(Docker.Engine.API.Configs.Request.Update.self)
    }
}

extension Docker.Engine.API.Configs {
    public enum Request {}
}

extension Docker.Engine.API.Configs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filters: String?

        public init(filters: String? = nil) {
            self.filters = filters
        }
    }
}

extension Docker.Engine.API.Configs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}

extension Docker.Engine.API.Configs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("Data")
        public var data: String?
        @Named("Templating")
        public var templating: Docker.Engine.Driver?

        public init(name: String? = nil, labels: [String: String]? = nil, data: String? = nil, templating: Docker.Engine.Driver? = nil) {
            self.name = name
            self.labels = labels
            self.data = data
            self.templating = templating
        }
    }
}
