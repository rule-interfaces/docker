import Coder_Macros
public import Docker_Engine_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DockerEngineContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exec: Exec.Interface, Sendable {
        public protocol Interface {
            var json: DockerEngineContracts.API.Exec.Json { get }
            func start(id: String, _ request: DockerEngineContracts.API.Exec.Request.Start) async throws(Docker.Engine.Failure)
            func resize(id: String, _ query: DockerEngineContracts.API.Exec.Request.ResizeQuery) async throws(Docker.Engine.Failure)
        }
    }
}

extension DockerEngineContracts.API.Exec: HTTP.Interface {}

extension DockerEngineContracts.API.Exec.Start: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/exec"
        \.id
        "start"
        HTTP.Body.json(DockerEngineContracts.API.Exec.Request.Start.self)
    }
}

extension DockerEngineContracts.API.Exec.Resize: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/exec"
        \.id
        "resize"
        HTTP.Query.form(DockerEngineContracts.API.Exec.Request.ResizeQuery.self)
    }
}

extension DockerEngineContracts.API.Exec {
    public enum Request {}
}

extension DockerEngineContracts.API.Exec.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Start: Hashable, Sendable, JSON.Coded {
        @Named("Detach")
        public var detach: Bool?
        @Named("Tty")
        public var tty: Bool?
        @Named("ConsoleSize")
        public var consoleSize: [Int64]?

        public init(detach: Bool? = nil, tty: Bool? = nil, consoleSize: [Int64]? = nil) {
            self.detach = detach
            self.tty = tty
            self.consoleSize = consoleSize
        }
    }
}

extension DockerEngineContracts.API.Exec.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResizeQuery: Hashable, Sendable, Form.Coded {
        public var h: Int64
        public var w: Int64

        public init(h: Int64, w: Int64) {
            self.h = h
            self.w = w
        }
    }
}
