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
import JSON

extension DockerEngineContracts.API.Containers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: DockerEngineContracts.API.Containers.Stats.Request.GetQuery) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerStatsResponse
        }
    }
}

extension DockerEngineContracts.API.Containers.Stats: HTTP.Interface {}

extension DockerEngineContracts.API.Containers.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/containers"
        \.id
        "stats"
        HTTP.Query.form(DockerEngineContracts.API.Containers.Stats.Request.GetQuery.self)
    }
}

extension DockerEngineContracts.API.Containers.Stats {
    public enum Request {}
}

extension DockerEngineContracts.API.Containers.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var stream: Bool?
        @Named("one-shot")
        public var oneShot: Bool?

        public init(stream: Bool? = nil, oneShot: Bool? = nil) {
            self.stream = stream
            self.oneShot = oneShot
        }
    }
}
