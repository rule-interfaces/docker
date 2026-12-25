public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Docker.Engine.API.Containers {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Top: Top.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: Docker.Engine.API.Containers.Top.Request.GetQuery) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerTopResponse
        }
    }
}

extension Docker.Engine.API.Containers.Top: HTTP.Interface {}

extension Docker.Engine.API.Containers.Top.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/containers"
        \.id
        "top"
        HTTP.Query.form(Docker.Engine.API.Containers.Top.Request.GetQuery.self)
    }
}

extension Docker.Engine.API.Containers.Top {
    public enum Request {}
}

extension Docker.Engine.API.Containers.Top.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var psArgs: String?

        public init(psArgs: String? = nil) {
            self.psArgs = psArgs
        }
    }
}
