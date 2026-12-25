import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Docker.Engine.API.Containers.Attach {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ws: Ws.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: Docker.Engine.API.Containers.Attach.Ws.Request.GetQuery) async throws(Docker.Engine.Failure)
        }
    }
}

extension Docker.Engine.API.Containers.Attach.Ws: HTTP.Interface {}

extension Docker.Engine.API.Containers.Attach.Ws.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/containers"
        \.id
        "attach/ws"
        HTTP.Query.form(Docker.Engine.API.Containers.Attach.Ws.Request.GetQuery.self)
    }
}

extension Docker.Engine.API.Containers.Attach.Ws {
    public enum Request {}
}

extension Docker.Engine.API.Containers.Attach.Ws.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("detachKeys")
        public var detachKeys: String?
        public var logs: Bool?
        public var stream: Bool?
        public var stdin: Bool?
        public var stdout: Bool?
        public var stderr: Bool?

        public init(detachKeys: String? = nil, logs: Bool? = nil, stream: Bool? = nil, stdin: Bool? = nil, stdout: Bool? = nil, stderr: Bool? = nil) {
            self.detachKeys = detachKeys
            self.logs = logs
            self.stream = stream
            self.stdin = stdin
            self.stdout = stdout
            self.stderr = stderr
        }
    }
}
