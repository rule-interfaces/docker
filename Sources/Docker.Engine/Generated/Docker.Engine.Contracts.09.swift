import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Docker.Engine.API.Containers {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attach: Attach.Interface, Sendable {
        public protocol Interface {
            var ws: Docker.Engine.API.Containers.Attach.Ws { get }
            func callAsFunction(id: String, _ query: Docker.Engine.API.Containers.Attach.RequestValues.CallAsFunctionQuery) async throws(Docker.Engine.Failure)
        }
    }
}

extension Docker.Engine.API.Containers.Attach: HTTP.Interface {}

extension Docker.Engine.API.Containers.Attach.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/containers"
        \.id
        "attach"
        HTTP.Query.form(Docker.Engine.API.Containers.Attach.RequestValues.CallAsFunctionQuery.self)
    }
}

extension Docker.Engine.API.Containers.Attach {
    public enum RequestValues {}
}

extension Docker.Engine.API.Containers.Attach.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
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
