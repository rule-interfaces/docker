import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeSpec: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("Role")
        public var role: Docker.Engine.NodeSpec.Role?
        @Named("Availability")
        public var availability: Docker.Engine.NodeSpec.Availability?

        public init(name: String? = nil, labels: [String: String]? = nil, role: Docker.Engine.NodeSpec.Role? = nil, availability: Docker.Engine.NodeSpec.Availability? = nil) {
            self.name = name
            self.labels = labels
            self.role = role
            self.availability = availability
        }
    }
}

extension Docker.Engine.NodeSpec.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "worker": .worker
            case "manager": .manager
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .worker: "worker"
        case .manager: "manager"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.NodeSpec.Availability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pause": .pause
            case "drain": .drain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pause: "pause"
        case .drain: "drain"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.NodeSpec {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case worker
        case manager
        case other(String)
    }
}

extension Docker.Engine.NodeSpec {
    public enum Availability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pause
        case drain
        case other(String)
    }
}
