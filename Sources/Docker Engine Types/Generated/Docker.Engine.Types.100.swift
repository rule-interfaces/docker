import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagerStatus: Hashable, Sendable, JSON.Coded {
        @Named("Leader")
        public var leader: Bool?
        @Named("Reachability")
        public var reachability: Docker.Engine.ManagerStatus.Reachability?
        @Named("Addr")
        public var addr: String?

        public init(leader: Bool? = nil, reachability: Docker.Engine.ManagerStatus.Reachability? = nil, addr: String? = nil) {
            self.leader = leader
            self.reachability = reachability
            self.addr = addr
        }
    }
}

extension Docker.Engine.ManagerStatus.Reachability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "unreachable": .unreachable
            case "reachable": .reachable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .unreachable: "unreachable"
        case .reachable: "reachable"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.ManagerStatus {
    public enum Reachability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case unreachable
        case reachable
        case other(String)
    }
}
