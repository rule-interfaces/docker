public import Byte
import Coder_Macros
public import Docker_Engine_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface

extension DockerEngineContracts.API.Containers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Archive: Archive.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: DockerEngineContracts.API.Containers.Archive.Request.GetQuery) async throws(Docker.Engine.Failure)
            func replace(id: String, _ query: DockerEngineContracts.API.Containers.Archive.Request.ReplaceQuery, _ request: [Byte]) async throws(Docker.Engine.Failure)
            func head(
                id: String,
                _ query: DockerEngineContracts.API.Containers.Archive.Request.HeadQuery
            ) async throws(Docker.Engine.Failure) -> HTTP.Reply.Message<DockerEngineContracts.API.Containers.Archive.Reply.HeadHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension DockerEngineContracts.API.Containers.Archive: HTTP.Interface {}

extension DockerEngineContracts.API.Containers.Archive.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/containers"
        \.id
        "archive"
        HTTP.Query.form(DockerEngineContracts.API.Containers.Archive.Request.GetQuery.self)
    }
}

extension DockerEngineContracts.API.Containers.Archive.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1.56/containers"
        \.id
        "archive"
        HTTP.Query.form(DockerEngineContracts.API.Containers.Archive.Request.ReplaceQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "x-tar"))
    }
}

extension DockerEngineContracts.API.Containers.Archive.Head: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "v1.56/containers"
        \.id
        "archive"
        HTTP.Query.form(DockerEngineContracts.API.Containers.Archive.Request.HeadQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DockerEngineContracts.API.Containers.Archive.Reply.HeadHeaders>, HTTP.Reply.Nothing>, Docker.Engine.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DockerEngineContracts.API.Containers.Archive.Reply.HeadHeaders.self), HTTP.Reply.Nothing()), or: Docker.Engine.Failure.refusal)
    }
}

extension DockerEngineContracts.API.Containers.Archive {
    public enum Request {}
}

extension DockerEngineContracts.API.Containers.Archive.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}

extension DockerEngineContracts.API.Containers.Archive.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var path: String
        @Named("noOverwriteDirNonDir")
        public var noOverwriteDirNonDir: String?
        @Named("copyUIDGID")
        public var copyUidGid: String?

        public init(path: String, noOverwriteDirNonDir: String? = nil, copyUidGid: String? = nil) {
            self.path = path
            self.noOverwriteDirNonDir = noOverwriteDirNonDir
            self.copyUidGid = copyUidGid
        }
    }
}

extension DockerEngineContracts.API.Containers.Archive.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadQuery: Hashable, Sendable, Form.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}

extension DockerEngineContracts.API.Containers.Archive {
    public enum Reply {}
}

extension DockerEngineContracts.API.Containers.Archive.Reply {
    public struct HeadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xDockerContainerPathStat: String?

        public init(xDockerContainerPathStat: String? = nil) {
            self.xDockerContainerPathStat = xDockerContainerPathStat
        }
    }
}

extension DockerEngineContracts.API.Containers.Archive.Reply.HeadHeaders {
    public static var names: [String] { ["X-Docker-Container-Path-Stat"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xDockerContainerPathStat: values.xDockerContainerPathStat)
    }

    public var values: Values { .init(xDockerContainerPathStat: xDockerContainerPathStat) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DockerEngineContracts.API.Containers.Archive.Reply.HeadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Docker-Container-Path-Stat")
        public var xDockerContainerPathStat: String?

        public init(xDockerContainerPathStat: String? = nil) {
            self.xDockerContainerPathStat = xDockerContainerPathStat
        }
    }
}
