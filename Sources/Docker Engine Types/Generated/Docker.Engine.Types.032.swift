public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Volume: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Driver")
        public var driver: String
        @Named("Mountpoint")
        public var mountpoint: String
        @Named("Labels")
        public var labels: [String: String]
        @Named("Scope")
        public var scope: Docker.Engine.Volume.Scope
        @Named("Options")
        public var options: [String: String]
        @Named("CreatedAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Status")
        public var status: [String: JSON]?
        @Named("ClusterVolume")
        public var clusterVolume: Docker.Engine.ClusterVolume?
        @Named("UsageData")
        public var usageData: Docker.Engine.Volume.UsageData?

        public init(
            name: String,
            driver: String,
            mountpoint: String,
            labels: [String: String],
            scope: Docker.Engine.Volume.Scope,
            options: [String: String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: [String: JSON]? = nil,
            clusterVolume: Docker.Engine.ClusterVolume? = nil,
            usageData: Docker.Engine.Volume.UsageData? = nil
        ) {
            self.name = name
            self.driver = driver
            self.mountpoint = mountpoint
            self.labels = labels
            self.scope = scope
            self.options = options
            self.createdAt = createdAt
            self.status = status
            self.clusterVolume = clusterVolume
            self.usageData = usageData
        }
    }
}

extension Docker.Engine.Volume.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "local": .local
            case "global": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "local"
        case .global: "global"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.Volume {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case global
        case other(String)
    }
}

extension Docker.Engine.Volume {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageData: Hashable, Sendable, JSON.Coded {
        @Named("Size")
        public var size: Int64
        @Named("RefCount")
        public var refCount: Int64

        public init(size: Int64, refCount: Int64) {
            self.size = size
            self.refCount = refCount
        }
    }
}
