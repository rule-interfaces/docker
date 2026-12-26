import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortSummary: Hashable, Sendable, JSON.Coded {
        @Named("PrivatePort")
        public var privatePort: Int64
        @Named("Type")
        public var type: Docker.Engine.PortSummary.TypeValue
        @Named("IP")
        public var ip: String?
        @Named("PublicPort")
        public var publicPort: Int64?

        public init(privatePort: Int64, type: Docker.Engine.PortSummary.TypeValue, ip: String? = nil, publicPort: Int64? = nil) {
            self.privatePort = privatePort
            self.type = type
            self.ip = ip
            self.publicPort = publicPort
        }
    }
}

extension Docker.Engine.PortSummary.TypeValue {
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

extension Docker.Engine.PortSummary {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case sctp
        case other(String)
    }
}
