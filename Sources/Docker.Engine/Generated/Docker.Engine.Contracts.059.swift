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
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var create: DockerEngineContracts.API.Secrets.Create { get }
            func list(_ query: DockerEngineContracts.API.Secrets.Request.ListQuery) async throws(Docker.Engine.Failure) -> [Docker.Engine.Secret]
            func get(id: String) async throws(Docker.Engine.Failure) -> Docker.Engine.Secret
            func delete(id: String) async throws(Docker.Engine.Failure)
            func update(id: String, _ query: DockerEngineContracts.API.Secrets.Request.UpdateQuery, _ request: DockerEngineContracts.API.Secrets.Request.Update) async throws(Docker.Engine.Failure)
        }
    }
}

extension DockerEngineContracts.API.Secrets: HTTP.Interface {}

extension DockerEngineContracts.API.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/secrets"
        HTTP.Query.form(DockerEngineContracts.API.Secrets.Request.ListQuery.self)
    }
}

extension DockerEngineContracts.API.Secrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/secrets"
        \.id
    }
}

extension DockerEngineContracts.API.Secrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1.56/secrets"
        \.id
    }
}

extension DockerEngineContracts.API.Secrets.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/secrets"
        \.id
        "update"
        HTTP.Query.form(DockerEngineContracts.API.Secrets.Request.UpdateQuery.self)
        HTTP.Body.json(DockerEngineContracts.API.Secrets.Request.Update.self)
    }
}

extension DockerEngineContracts.API.Secrets {
    public enum Request {}
}

extension DockerEngineContracts.API.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filters: String?

        public init(filters: String? = nil) {
            self.filters = filters
        }
    }
}

extension DockerEngineContracts.API.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}

extension DockerEngineContracts.API.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("Data")
        public var data: String?
        @Named("Driver")
        public var driver: Docker.Engine.Driver?
        @Named("Templating")
        public var templating: Docker.Engine.Driver?

        public init(name: String? = nil, labels: [String: String]? = nil, data: String? = nil, driver: Docker.Engine.Driver? = nil, templating: Docker.Engine.Driver? = nil) {
            self.name = name
            self.labels = labels
            self.data = data
            self.driver = driver
            self.templating = templating
        }
    }
}
