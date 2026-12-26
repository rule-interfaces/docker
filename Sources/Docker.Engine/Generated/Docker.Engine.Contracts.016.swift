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

extension DockerEngineContracts.API.Images {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func list(name: String, _ query: DockerEngineContracts.API.Images.History.Request.ListQuery) async throws(Docker.Engine.Failure) -> [Docker.Engine.ImageHistoryResponseItem]
        }
    }
}

extension DockerEngineContracts.API.Images.History: HTTP.Interface {}

extension DockerEngineContracts.API.Images.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/images"
        \.name
        "history"
        HTTP.Query.form(DockerEngineContracts.API.Images.History.Request.ListQuery.self)
    }
}

extension DockerEngineContracts.API.Images.History {
    public enum Request {}
}

extension DockerEngineContracts.API.Images.History.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var platform: String?

        public init(platform: String? = nil) {
            self.platform = platform
        }
    }
}
