import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Health: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: Docker.Engine.Health.Status?
        @Named("FailingStreak")
        public var failingStreak: Int64?
        @Named("Log")
        public var log: [Docker.Engine.HealthcheckResult?]?

        public init(status: Docker.Engine.Health.Status? = nil, failingStreak: Int64? = nil, log: [Docker.Engine.HealthcheckResult?]? = nil) {
            self.status = status
            self.failingStreak = failingStreak
            self.log = log
        }
    }
}

extension Docker.Engine.Health.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "starting": .starting
            case "healthy": .healthy
            case "unhealthy": .unhealthy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .starting: "starting"
        case .healthy: "healthy"
        case .unhealthy: "unhealthy"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.Health {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case starting
        case healthy
        case unhealthy
        case other(String)
    }
}
