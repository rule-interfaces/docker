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
public import JSON
public import JSON_Macros

extension DockerEngineContracts.API.Containers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prune: Prune.Interface, Sendable {
        public protocol Interface {
            func create(_ query: DockerEngineContracts.API.Containers.Prune.Request.CreateQuery) async throws(Docker.Engine.Failure) -> DockerEngineContracts.API.Containers.Prune.Reply.Create
        }
    }
}

extension DockerEngineContracts.API.Containers.Prune: HTTP.Interface {}

extension DockerEngineContracts.API.Containers.Prune.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/containers/prune"
        HTTP.Query.form(DockerEngineContracts.API.Containers.Prune.Request.CreateQuery.self)
    }
}

extension DockerEngineContracts.API.Containers.Prune {
    public enum Request {}
}

extension DockerEngineContracts.API.Containers.Prune.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var filters: String?

        public init(filters: String? = nil) {
            self.filters = filters
        }
    }
}

extension DockerEngineContracts.API.Containers.Prune {
    public enum Reply {}
}

extension DockerEngineContracts.API.Containers.Prune.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("ContainersDeleted")
        public var containersDeleted: [String]?
        @Named("SpaceReclaimed")
        public var spaceReclaimed: Int64?

        public init(containersDeleted: [String]? = nil, spaceReclaimed: Int64? = nil) {
            self.containersDeleted = containersDeleted
            self.spaceReclaimed = spaceReclaimed
        }
    }
}
