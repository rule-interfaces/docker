import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestartPolicy: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: Docker.Engine.RestartPolicy.Name?
        @Named("MaximumRetryCount")
        public var maximumRetryCount: Int64?

        public init(name: Docker.Engine.RestartPolicy.Name? = nil, maximumRetryCount: Int64? = nil) {
            self.name = name
            self.maximumRetryCount = maximumRetryCount
        }
    }
}

extension Docker.Engine.RestartPolicy.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no": .no
            case "always": .always
            case "unless-stopped": .unlessStopped
            case "on-failure": .onFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .no: "no"
        case .always: "always"
        case .unlessStopped: "unless-stopped"
        case .onFailure: "on-failure"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.RestartPolicy {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case no
        case always
        case unlessStopped
        case onFailure
        case other(String)
    }
}
