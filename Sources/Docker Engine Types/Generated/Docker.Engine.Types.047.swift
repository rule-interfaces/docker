import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointSpec: Hashable, Sendable, JSON.Coded {
        @Named("Mode")
        public var mode: Docker.Engine.EndpointSpec.Mode?
        @Named("Ports")
        public var ports: [Docker.Engine.EndpointPortConfig]?

        public init(mode: Docker.Engine.EndpointSpec.Mode? = nil, ports: [Docker.Engine.EndpointPortConfig]? = nil) {
            self.mode = mode
            self.ports = ports
        }
    }
}

extension Docker.Engine.EndpointSpec.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "vip": .vip
            case "dnsrr": .dnsrr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .vip: "vip"
        case .dnsrr: "dnsrr"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.EndpointSpec {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vip
        case dnsrr
        case other(String)
    }
}
