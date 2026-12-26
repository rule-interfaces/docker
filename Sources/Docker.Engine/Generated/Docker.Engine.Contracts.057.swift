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

extension DockerEngineContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            var logs: DockerEngineContracts.API.Tasks.Logs { get }
            func list(_ query: DockerEngineContracts.API.Tasks.Request.ListQuery) async throws(Docker.Engine.Failure) -> [Docker.Engine.Task]
            func get(id: String) async throws(Docker.Engine.Failure) -> Docker.Engine.Task
        }
    }
}

extension DockerEngineContracts.API.Tasks: HTTP.Interface {}

extension DockerEngineContracts.API.Tasks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/tasks"
        HTTP.Query.form(DockerEngineContracts.API.Tasks.Request.ListQuery.self)
    }
}

extension DockerEngineContracts.API.Tasks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/tasks"
        \.id
    }
}

extension DockerEngineContracts.API.Tasks {
    public enum Request {}
}

extension DockerEngineContracts.API.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filters: String?

        public init(filters: String? = nil) {
            self.filters = filters
        }
    }
}
