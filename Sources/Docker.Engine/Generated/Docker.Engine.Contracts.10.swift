public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Docker.Engine.API.Containers {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Archive: Archive.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: Docker.Engine.API.Containers.Archive.Request.GetQuery) async throws(Docker.Engine.Failure)
            func replace(id: String, _ query: Docker.Engine.API.Containers.Archive.Request.ReplaceQuery, _ request: [Byte]) async throws(Docker.Engine.Failure)
            func head(id: String, _ query: Docker.Engine.API.Containers.Archive.Request.HeadQuery) async throws(Docker.Engine.Failure)
        }
    }
}

extension Docker.Engine.API.Containers.Archive: HTTP.Interface {}

extension Docker.Engine.API.Containers.Archive.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/containers"
        \.id
        "archive"
        HTTP.Query.form(Docker.Engine.API.Containers.Archive.Request.GetQuery.self)
    }
}

extension Docker.Engine.API.Containers.Archive.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1.56/containers"
        \.id
        "archive"
        HTTP.Query.form(Docker.Engine.API.Containers.Archive.Request.ReplaceQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "x-tar"))
    }
}

extension Docker.Engine.API.Containers.Archive.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "v1.56/containers"
        \.id
        "archive"
        HTTP.Query.form(Docker.Engine.API.Containers.Archive.Request.HeadQuery.self)
    }
}

extension Docker.Engine.API.Containers.Archive {
    public enum Request {}
}

extension Docker.Engine.API.Containers.Archive.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}

extension Docker.Engine.API.Containers.Archive.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var path: String
        @Named("noOverwriteDirNonDir")
        public var noOverwriteDirNonDir: String?
        @Named("copyUIDGID")
        public var copyUIDGID: String?

        public init(path: String, noOverwriteDirNonDir: String? = nil, copyUIDGID: String? = nil) {
            self.path = path
            self.noOverwriteDirNonDir = noOverwriteDirNonDir
            self.copyUIDGID = copyUIDGID
        }
    }
}

extension Docker.Engine.API.Containers.Archive.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadQuery: Hashable, Sendable, Form.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}
