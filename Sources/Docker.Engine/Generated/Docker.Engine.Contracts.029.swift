public import Docker_Engine_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
import JSON

extension DockerEngineContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func getStream(_ query: DockerEngineContracts.API.Events.Request.GetQuery) async throws(Docker.Engine.Failure) -> HTTP.Stream<Docker.Engine.EventMessage, Docker.Engine.Failure>
            func get(_ query: DockerEngineContracts.API.Events.Request.GetQuery) async throws(Docker.Engine.Failure) -> Docker.Engine.EventMessage
        }
    }
}

extension DockerEngineContracts.API.Events: HTTP.Interface {}

extension DockerEngineContracts.API.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/events"
        HTTP.Query.form(DockerEngineContracts.API.Events.Request.GetQuery.self)
    }
}

extension DockerEngineContracts.API.Events.GetStream: HTTP.Streaming {
    public typealias Part = Docker.Engine.EventMessage

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/events"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/jsonl"))
        HTTP.Query.form(DockerEngineContracts.API.Events.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension DockerEngineContracts.API.Events {
    public enum Request {}
}

extension DockerEngineContracts.API.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var since: String?
        public var until: String?
        public var filters: String?

        public init(since: String? = nil, until: String? = nil, filters: String? = nil) {
            self.since = since
            self.until = until
            self.filters = filters
        }
    }
}
