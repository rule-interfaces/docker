public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterVolume: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var id: String?
        @Named("Version")
        public var version: Docker.Engine.ObjectVersion?
        @Named("CreatedAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("UpdatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Spec")
        public var spec: Docker.Engine.ClusterVolumeSpec?
        @Named("Info")
        public var info: Docker.Engine.ClusterVolume.Info?
        @Named("PublishStatus")
        public var publishStatus: [Docker.Engine.ClusterVolume.PublishStatus]?

        public init(
            id: String? = nil,
            version: Docker.Engine.ObjectVersion? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            spec: Docker.Engine.ClusterVolumeSpec? = nil,
            info: Docker.Engine.ClusterVolume.Info? = nil,
            publishStatus: [Docker.Engine.ClusterVolume.PublishStatus]? = nil
        ) {
            self.id = id
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.spec = spec
            self.info = info
            self.publishStatus = publishStatus
        }
    }
}

extension Docker.Engine.ClusterVolume.PublishStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending-publish": .pendingPublish
            case "published": .published
            case "pending-node-unpublish": .pendingNodeUnpublish
            case "pending-controller-unpublish": .pendingControllerUnpublish
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingPublish: "pending-publish"
        case .published: "published"
        case .pendingNodeUnpublish: "pending-node-unpublish"
        case .pendingControllerUnpublish: "pending-controller-unpublish"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.ClusterVolume.PublishStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingPublish
        case published
        case pendingNodeUnpublish
        case pendingControllerUnpublish
        case other(String)
    }
}

extension Docker.Engine.ClusterVolume {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        @Named("CapacityBytes")
        public var capacityBytes: Int64?
        @Named("VolumeContext")
        public var volumeContext: [String: String]?
        @Named("VolumeID")
        public var volumeId: String?
        @Named("AccessibleTopology")
        public var accessibleTopology: [Docker.Engine.Topology]?

        public init(capacityBytes: Int64? = nil, volumeContext: [String: String]? = nil, volumeId: String? = nil, accessibleTopology: [Docker.Engine.Topology]? = nil) {
            self.capacityBytes = capacityBytes
            self.volumeContext = volumeContext
            self.volumeId = volumeId
            self.accessibleTopology = accessibleTopology
        }
    }
}

extension Docker.Engine.ClusterVolume {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishStatus: Hashable, Sendable, JSON.Coded {
        @Named("NodeID")
        public var nodeId: String?
        @Named("State")
        public var state: Docker.Engine.ClusterVolume.PublishStatus.State?
        @Named("PublishContext")
        public var publishContext: [String: String]?

        public init(nodeId: String? = nil, state: Docker.Engine.ClusterVolume.PublishStatus.State? = nil, publishContext: [String: String]? = nil) {
            self.nodeId = nodeId
            self.state = state
            self.publishContext = publishContext
        }
    }
}
