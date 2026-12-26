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

extension DockerEngineContracts.API.System {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Df: Df.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DockerEngineContracts.API.System.Df.Request.GetQuery) async throws(Docker.Engine.Failure) -> DockerEngineContracts.API.System.Df.Reply.Get
        }
    }
}

extension DockerEngineContracts.API.System.Df: HTTP.Interface {}

extension DockerEngineContracts.API.System.Df.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/system/df"
        HTTP.Query.form(DockerEngineContracts.API.System.Df.Request.GetQuery.self)
    }
}

extension DockerEngineContracts.API.System.Df {
    public enum Request {}
}

extension DockerEngineContracts.API.System.Df.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var type: [DockerEngineContracts.API.System.Df.Request.GetQuery.TypeValue]?
        public var verbose: Bool?

        public init(type: [DockerEngineContracts.API.System.Df.Request.GetQuery.TypeValue]? = nil, verbose: Bool? = nil) {
            self.type = type
            self.verbose = verbose
        }
    }
}

extension DockerEngineContracts.API.System.Df {
    public enum Reply {}
}

extension DockerEngineContracts.API.System.Df.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("ImageUsage")
        public var imageUsage: Docker.Engine.ImagesDiskUsage?
        @Named("ContainerUsage")
        public var containerUsage: Docker.Engine.ContainersDiskUsage?
        @Named("VolumeUsage")
        public var volumeUsage: Docker.Engine.VolumesDiskUsage?
        @Named("BuildCacheUsage")
        public var buildCacheUsage: Docker.Engine.BuildCacheDiskUsage?

        public init(
            imageUsage: Docker.Engine.ImagesDiskUsage? = nil,
            containerUsage: Docker.Engine.ContainersDiskUsage? = nil,
            volumeUsage: Docker.Engine.VolumesDiskUsage? = nil,
            buildCacheUsage: Docker.Engine.BuildCacheDiskUsage? = nil
        ) {
            self.imageUsage = imageUsage
            self.containerUsage = containerUsage
            self.volumeUsage = volumeUsage
            self.buildCacheUsage = buildCacheUsage
        }
    }
}

extension DockerEngineContracts.API.System.Df.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension DockerEngineContracts.API.System.Df.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case container
        case image
        case volume
        case buildCache = "build-cache"
    }
}
