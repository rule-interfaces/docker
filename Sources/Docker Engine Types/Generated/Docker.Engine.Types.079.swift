import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwarmInfo: Hashable, Sendable, JSON.Coded {
        @Named("NodeID")
        public var nodeID: String?
        @Named("NodeAddr")
        public var nodeAddr: String?
        @Named("LocalNodeState")
        public var localNodeState: Docker.Engine.SwarmInfo.LocalNodeState?
        @Named("ControlAvailable")
        public var controlAvailable: Bool?
        @Named("Error")
        public var error: String?
        @Named("RemoteManagers")
        public var remoteManagers: [Docker.Engine.PeerNode]?
        @Named("Nodes")
        public var nodes: Int64?
        @Named("Managers")
        public var managers: Int64?
        @Named("Cluster")
        public var cluster: Docker.Engine.ClusterInfo?

        public init(
            nodeID: String? = nil,
            nodeAddr: String? = nil,
            localNodeState: Docker.Engine.SwarmInfo.LocalNodeState? = nil,
            controlAvailable: Bool? = nil,
            error: String? = nil,
            remoteManagers: [Docker.Engine.PeerNode]? = nil,
            nodes: Int64? = nil,
            managers: Int64? = nil,
            cluster: Docker.Engine.ClusterInfo? = nil
        ) {
            self.nodeID = nodeID
            self.nodeAddr = nodeAddr
            self.localNodeState = localNodeState
            self.controlAvailable = controlAvailable
            self.error = error
            self.remoteManagers = remoteManagers
            self.nodes = nodes
            self.managers = managers
            self.cluster = cluster
        }
    }
}

extension Docker.Engine.SwarmInfo.LocalNodeState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inactive": .inactive
            case "pending": .pending
            case "active": .active
            case "error": .error
            case "locked": .locked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inactive: "inactive"
        case .pending: "pending"
        case .active: "active"
        case .error: "error"
        case .locked: "locked"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.SwarmInfo {
    public enum LocalNodeState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inactive
        case pending
        case active
        case error
        case locked
        case other(String)
    }
}
