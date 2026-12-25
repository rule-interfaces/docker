import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterInfo: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var iD: String?
        @Named("Version")
        public var version: Docker.Engine.ObjectVersion?
        @Named("CreatedAt")
        public var createdAt: String?
        @Named("UpdatedAt")
        public var updatedAt: String?
        @Named("Spec")
        public var spec: Docker.Engine.SwarmSpec?
        @Named("TLSInfo")
        public var tLSInfo: Docker.Engine.TLSInfo?
        @Named("RootRotationInProgress")
        public var rootRotationInProgress: Bool?
        @Named("DataPathPort")
        public var dataPathPort: Int64?
        @Named("DefaultAddrPool")
        public var defaultAddrPool: [String]?
        @Named("SubnetSize")
        public var subnetSize: Int64?

        public init(
            iD: String? = nil,
            version: Docker.Engine.ObjectVersion? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            spec: Docker.Engine.SwarmSpec? = nil,
            tLSInfo: Docker.Engine.TLSInfo? = nil,
            rootRotationInProgress: Bool? = nil,
            dataPathPort: Int64? = nil,
            defaultAddrPool: [String]? = nil,
            subnetSize: Int64? = nil
        ) {
            self.iD = iD
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.spec = spec
            self.tLSInfo = tLSInfo
            self.rootRotationInProgress = rootRotationInProgress
            self.dataPathPort = dataPathPort
            self.defaultAddrPool = defaultAddrPool
            self.subnetSize = subnetSize
        }
    }
}
