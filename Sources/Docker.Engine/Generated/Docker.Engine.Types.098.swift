import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeStatus: Hashable, Sendable, JSON.Coded {
        @Named("State")
        public var state: Docker.Engine.NodeStatus.State?
        @Named("Message")
        public var message: String?
        @Named("Addr")
        public var addr: String?

        public init(state: Docker.Engine.NodeStatus.State? = nil, message: String? = nil, addr: String? = nil) {
            self.state = state
            self.message = message
            self.addr = addr
        }
    }
}

extension Docker.Engine.NodeStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case unknown
        case down
        case ready
        case disconnected
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "unknown": .unknown
                case "down": .down
                case "ready": .ready
                case "disconnected": .disconnected
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .unknown: "unknown"
            case .down: "down"
            case .ready: "ready"
            case .disconnected: "disconnected"
            case .other(let value): value
            }
        }
    }
}
