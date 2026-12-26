import Coder_Macros
public import Docker_Engine_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DockerEngineContracts.API.Secrets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DockerEngineContracts.API.Secrets.Create.Request.Create) async throws(Docker.Engine.Failure) -> Docker.Engine.IDResponse
        }
    }
}

extension DockerEngineContracts.API.Secrets.Create: HTTP.Interface {}

extension DockerEngineContracts.API.Secrets.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/secrets/create"
        HTTP.Body.json(DockerEngineContracts.API.Secrets.Create.Request.Create.self)
    }
}

extension DockerEngineContracts.API.Secrets.Create {
    public enum Request {}
}

extension DockerEngineContracts.API.Secrets.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
