import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Docker.Engine.API.Configs {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Docker.Engine.API.Configs.Create.Request.Create) async throws(Docker.Engine.Failure) -> Docker.Engine.IDResponse
        }
    }
}

extension Docker.Engine.API.Configs.Create: HTTP.Interface {}

extension Docker.Engine.API.Configs.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/configs/create"
        HTTP.Body.json(Docker.Engine.API.Configs.Create.Request.Create.self)
    }
}

extension Docker.Engine.API.Configs.Create {
    public enum Request {}
}

extension Docker.Engine.API.Configs.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
