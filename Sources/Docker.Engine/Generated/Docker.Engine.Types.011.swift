import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceMapping: Hashable, Sendable, JSON.Coded {
        @Named("PathOnHost")
        public var pathOnHost: String?
        @Named("PathInContainer")
        public var pathInContainer: String?
        @Named("CgroupPermissions")
        public var cgroupPermissions: String?

        public init(pathOnHost: String? = nil, pathInContainer: String? = nil, cgroupPermissions: String? = nil) {
            self.pathOnHost = pathOnHost
            self.pathInContainer = pathInContainer
            self.cgroupPermissions = cgroupPermissions
        }
    }
}
