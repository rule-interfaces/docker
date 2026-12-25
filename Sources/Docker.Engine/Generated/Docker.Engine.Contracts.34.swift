import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Docker.Engine.API.Volumes {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Docker.Engine.API.Volumes.Create.Request.Create) async throws(Docker.Engine.Failure) -> Docker.Engine.Volume
        }
    }
}

extension Docker.Engine.API.Volumes.Create: HTTP.Interface {}

extension Docker.Engine.API.Volumes.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/volumes/create"
        HTTP.Body.json(Docker.Engine.API.Volumes.Create.Request.Create.self)
    }
}

extension Docker.Engine.API.Volumes.Create {
    public enum Request {}
}

extension Docker.Engine.API.Volumes.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Driver")
        public var driver: String?
        @Named("DriverOpts")
        public var driverOpts: [String: String]?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("ClusterVolumeSpec")
        public var clusterVolumeSpec: Docker.Engine.ClusterVolumeSpec?

        public init(name: String? = nil, driver: String? = nil, driverOpts: [String: String]? = nil, labels: [String: String]? = nil, clusterVolumeSpec: Docker.Engine.ClusterVolumeSpec? = nil) {
            self.name = name
            self.driver = driver
            self.driverOpts = driverOpts
            self.labels = labels
            self.clusterVolumeSpec = clusterVolumeSpec
        }
    }
}
