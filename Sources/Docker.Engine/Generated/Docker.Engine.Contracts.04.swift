public import Byte
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension Docker.Engine.API.Containers {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: Docker.Engine.API.Containers.Logs.Request.GetQuery) async throws(Docker.Engine.Failure) -> [Byte]
        }
    }
}

extension Docker.Engine.API.Containers.Logs: HTTP.Interface {}

extension Docker.Engine.API.Containers.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/containers"
        \.id
        "logs"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.docker.raw-stream"))
        HTTP.Query.form(Docker.Engine.API.Containers.Logs.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Docker.Engine.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.docker.raw-stream"), or: Docker.Engine.Failure.refusal)
    }
}

extension Docker.Engine.API.Containers.Logs {
    public enum Request {}
}

extension Docker.Engine.API.Containers.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var follow: Bool?
        public var stdout: Bool?
        public var stderr: Bool?
        public var since: Int64?
        public var until: Int64?
        public var timestamps: Bool?
        public var tail: String?

        public init(follow: Bool? = nil, stdout: Bool? = nil, stderr: Bool? = nil, since: Int64? = nil, until: Int64? = nil, timestamps: Bool? = nil, tail: String? = nil) {
            self.follow = follow
            self.stdout = stdout
            self.stderr = stderr
            self.since = since
            self.until = until
            self.timestamps = timestamps
            self.tail = tail
        }
    }
}
