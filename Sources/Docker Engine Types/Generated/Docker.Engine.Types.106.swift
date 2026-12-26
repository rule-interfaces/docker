import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointPortConfig: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Protocol")
        public var `protocol`: Docker.Engine.EndpointPortConfig.ProtocolValue?
        @Named("TargetPort")
        public var targetPort: Int64?
        @Named("PublishedPort")
        public var publishedPort: Int64?
        @Named("PublishMode")
        public var publishMode: Docker.Engine.EndpointPortConfig.PublishMode?

        public init(
            name: String? = nil,
            protocol: Docker.Engine.EndpointPortConfig.ProtocolValue? = nil,
            targetPort: Int64? = nil,
            publishedPort: Int64? = nil,
            publishMode: Docker.Engine.EndpointPortConfig.PublishMode? = nil
        ) {
            self.name = name
            self.`protocol` = `protocol`
            self.targetPort = targetPort
            self.publishedPort = publishedPort
            self.publishMode = publishMode
        }
    }
}

extension Docker.Engine.EndpointPortConfig.ProtocolValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tcp": .tcp
            case "udp": .udp
            case "sctp": .sctp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tcp: "tcp"
        case .udp: "udp"
        case .sctp: "sctp"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.EndpointPortConfig.PublishMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ingress": .ingress
            case "host": .host
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ingress: "ingress"
        case .host: "host"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.EndpointPortConfig {
    public enum ProtocolValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case sctp
        case other(String)
    }
}

extension Docker.Engine.EndpointPortConfig {
    public enum PublishMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ingress
        case host
        case other(String)
    }
}
