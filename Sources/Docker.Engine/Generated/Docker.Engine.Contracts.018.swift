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

extension DockerEngineContracts.API.Images {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prune: Prune.Interface, Sendable {
        public protocol Interface {
            func create(_ query: DockerEngineContracts.API.Images.Prune.Request.CreateQuery) async throws(Docker.Engine.Failure) -> DockerEngineContracts.API.Images.Prune.Reply.Create
        }
    }
}

extension DockerEngineContracts.API.Images.Prune: HTTP.Interface {}

extension DockerEngineContracts.API.Images.Prune.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/images/prune"
        HTTP.Query.form(DockerEngineContracts.API.Images.Prune.Request.CreateQuery.self)
    }
}

extension DockerEngineContracts.API.Images.Prune {
    public enum Request {}
}

extension DockerEngineContracts.API.Images.Prune.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var filters: String?

        public init(filters: String? = nil) {
            self.filters = filters
        }
    }
}

extension DockerEngineContracts.API.Images.Prune {
    public enum Reply {}
}

extension DockerEngineContracts.API.Images.Prune.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("ImagesDeleted")
        public var imagesDeleted: [Docker.Engine.ImageDeleteResponseItem]?
        @Named("SpaceReclaimed")
        public var spaceReclaimed: Int64?

        public init(imagesDeleted: [Docker.Engine.ImageDeleteResponseItem]? = nil, spaceReclaimed: Int64? = nil) {
            self.imagesDeleted = imagesDeleted
            self.spaceReclaimed = spaceReclaimed
        }
    }
}
