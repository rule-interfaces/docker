public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Docker.Engine.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Docker.Engine.API.Events.Request.GetQuery) async throws(Docker.Engine.Failure) -> Docker.Engine.EventMessage
        }
    }
}

extension Docker.Engine.API.Events: HTTP.Interface {}

extension Docker.Engine.API.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/events"
        HTTP.Query.form(Docker.Engine.API.Events.Request.GetQuery.self)
    }
}

extension Docker.Engine.API.Events {
    public enum Request {}
}

extension Docker.Engine.API.Events.Request {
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
