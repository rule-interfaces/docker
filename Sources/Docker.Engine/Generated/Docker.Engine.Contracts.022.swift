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

extension DockerEngineContracts.API.Build {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prune: Prune.Interface, Sendable {
        public protocol Interface {
            func create(_ query: DockerEngineContracts.API.Build.Prune.Request.CreateQuery) async throws(Docker.Engine.Failure) -> DockerEngineContracts.API.Build.Prune.Reply.Create
        }
    }
}

extension DockerEngineContracts.API.Build.Prune: HTTP.Interface {}

extension DockerEngineContracts.API.Build.Prune.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/build/prune"
        HTTP.Query.form(DockerEngineContracts.API.Build.Prune.Request.CreateQuery.self)
    }
}

extension DockerEngineContracts.API.Build.Prune {
    public enum Request {}
}

extension DockerEngineContracts.API.Build.Prune.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("reserved-space")
        public var reservedSpace: Int64?
        @Named("max-used-space")
        public var maxUsedSpace: Int64?
        @Named("min-free-space")
        public var minFreeSpace: Int64?
        public var all: Bool?
        public var filters: String?

        public init(reservedSpace: Int64? = nil, maxUsedSpace: Int64? = nil, minFreeSpace: Int64? = nil, all: Bool? = nil, filters: String? = nil) {
            self.reservedSpace = reservedSpace
            self.maxUsedSpace = maxUsedSpace
            self.minFreeSpace = minFreeSpace
            self.all = all
            self.filters = filters
        }
    }
}

extension DockerEngineContracts.API.Build.Prune {
    public enum Reply {}
}

extension DockerEngineContracts.API.Build.Prune.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("CachesDeleted")
        public var cachesDeleted: [String]?
        @Named("SpaceReclaimed")
        public var spaceReclaimed: Int64?

        public init(cachesDeleted: [String]? = nil, spaceReclaimed: Int64? = nil) {
            self.cachesDeleted = cachesDeleted
            self.spaceReclaimed = spaceReclaimed
        }
    }
}
