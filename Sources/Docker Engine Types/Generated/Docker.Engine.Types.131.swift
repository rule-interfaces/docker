public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignatureTimestamp: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: Docker.Engine.SignatureTimestamp.TypeValue?
        @Named("URI")
        public var uri: String?
        @Named("Timestamp")
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(type: Docker.Engine.SignatureTimestamp.TypeValue? = nil, uri: String? = nil, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.type = type
            self.uri = uri
            self.timestamp = timestamp
        }
    }
}

extension Docker.Engine.SignatureTimestamp.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Tlog": .tlog
            case "TimestampAuthority": .timestampAuthority
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tlog: "Tlog"
        case .timestampAuthority: "TimestampAuthority"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.SignatureTimestamp {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tlog
        case timestampAuthority
        case other(String)
    }
}
