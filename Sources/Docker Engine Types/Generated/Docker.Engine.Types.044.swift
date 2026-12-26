public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Swarm: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var iD: String?
        @Named("Version")
        public var version: Docker.Engine.ObjectVersion?
        @Named("CreatedAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("UpdatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Spec")
        public var spec: Docker.Engine.SwarmSpec?
        @Named("TLSInfo")
        public var tLSInfo: Docker.Engine.TLSInfo?
        @Named("RootRotationInProgress")
        public var rootRotationInProgress: Bool?
        @Named("DataPathPort")
        public var dataPathPort: UInt32?
        @Named("DefaultAddrPool")
        public var defaultAddrPool: [String]?
        @Named("SubnetSize")
        public var subnetSize: UInt32?
        @Named("JoinTokens")
        public var joinTokens: Docker.Engine.JoinTokens?

        public init(
            iD: String? = nil,
            version: Docker.Engine.ObjectVersion? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            spec: Docker.Engine.SwarmSpec? = nil,
            tLSInfo: Docker.Engine.TLSInfo? = nil,
            rootRotationInProgress: Bool? = nil,
            dataPathPort: UInt32? = nil,
            defaultAddrPool: [String]? = nil,
            subnetSize: UInt32? = nil,
            joinTokens: Docker.Engine.JoinTokens? = nil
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
            self.joinTokens = joinTokens
        }
    }
}
