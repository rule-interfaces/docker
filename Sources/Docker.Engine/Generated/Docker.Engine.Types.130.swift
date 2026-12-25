import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignatureTimestamp: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: Docker.Engine.SignatureTimestamp.TypeValue?
        @Named("URI")
        public var uRI: String?
        @Named("Timestamp")
        public var timestamp: String?

        public init(type: Docker.Engine.SignatureTimestamp.TypeValue? = nil, uRI: String? = nil, timestamp: String? = nil) {
            self.type = type
            self.uRI = uRI
            self.timestamp = timestamp
        }
    }
}

extension Docker.Engine.SignatureTimestamp {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case tlog
        case timestampAuthority
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "Tlog": .tlog
                case "TimestampAuthority": .timestampAuthority
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .tlog: "Tlog"
            case .timestampAuthority: "TimestampAuthority"
            case .other(let value): value
            }
        }
    }
}
