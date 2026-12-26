import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceSpec: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("TaskTemplate")
        public var taskTemplate: Docker.Engine.TaskSpec?
        @Named("Mode")
        public var mode: Docker.Engine.ServiceSpec.Mode?
        @Named("UpdateConfig")
        public var updateConfig: Docker.Engine.ServiceSpec.UpdateConfig?
        @Named("RollbackConfig")
        public var rollbackConfig: Docker.Engine.ServiceSpec.RollbackConfig?
        @Named("Networks")
        public var networks: [Docker.Engine.NetworkAttachmentConfig]?
        @Named("EndpointSpec")
        public var endpointSpec: Docker.Engine.EndpointSpec?

        public init(
            name: String? = nil,
            labels: [String: String]? = nil,
            taskTemplate: Docker.Engine.TaskSpec? = nil,
            mode: Docker.Engine.ServiceSpec.Mode? = nil,
            updateConfig: Docker.Engine.ServiceSpec.UpdateConfig? = nil,
            rollbackConfig: Docker.Engine.ServiceSpec.RollbackConfig? = nil,
            networks: [Docker.Engine.NetworkAttachmentConfig]? = nil,
            endpointSpec: Docker.Engine.EndpointSpec? = nil
        ) {
            self.name = name
            self.labels = labels
            self.taskTemplate = taskTemplate
            self.mode = mode
            self.updateConfig = updateConfig
            self.rollbackConfig = rollbackConfig
            self.networks = networks
            self.endpointSpec = endpointSpec
        }
    }
}

extension Docker.Engine.ServiceSpec.Mode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replicated: Hashable, Sendable, JSON.Coded {
        @Named("Replicas")
        public var replicas: Int64?

        public init(replicas: Int64? = nil) {
            self.replicas = replicas
        }
    }
}

extension Docker.Engine.ServiceSpec.Mode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicatedJob: Hashable, Sendable, JSON.Coded {
        @Named("MaxConcurrent")
        public var maxConcurrent: Int64?
        @Named("TotalCompletions")
        public var totalCompletions: Int64?

        public init(maxConcurrent: Int64? = nil, totalCompletions: Int64? = nil) {
            self.maxConcurrent = maxConcurrent
            self.totalCompletions = totalCompletions
        }
    }
}

extension Docker.Engine.ServiceSpec.UpdateConfig.FailureAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "continue": .`continue`
            case "pause": .pause
            case "rollback": .rollback
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "continue"
        case .pause: "pause"
        case .rollback: "rollback"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.ServiceSpec.UpdateConfig.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stop-first": .stopFirst
            case "start-first": .startFirst
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stopFirst: "stop-first"
        case .startFirst: "start-first"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.ServiceSpec.UpdateConfig {
    public enum FailureAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case pause
        case rollback
        case other(String)
    }
}

extension Docker.Engine.ServiceSpec.UpdateConfig {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stopFirst
        case startFirst
        case other(String)
    }
}

extension Docker.Engine.ServiceSpec.RollbackConfig.FailureAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "continue": .`continue`
            case "pause": .pause
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "continue"
        case .pause: "pause"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.ServiceSpec.RollbackConfig.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stop-first": .stopFirst
            case "start-first": .startFirst
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stopFirst: "stop-first"
        case .startFirst: "start-first"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.ServiceSpec.RollbackConfig {
    public enum FailureAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case pause
        case other(String)
    }
}

extension Docker.Engine.ServiceSpec.RollbackConfig {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stopFirst
        case startFirst
        case other(String)
    }
}

extension Docker.Engine.ServiceSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mode: Hashable, Sendable, JSON.Coded {
        @Named("Replicated")
        public var replicated: Docker.Engine.ServiceSpec.Mode.Replicated?
        @Named("Global")
        public var global: JSON?
        @Named("ReplicatedJob")
        public var replicatedJob: Docker.Engine.ServiceSpec.Mode.ReplicatedJob?
        @Named("GlobalJob")
        public var globalJob: JSON?

        public init(replicated: Docker.Engine.ServiceSpec.Mode.Replicated? = nil, global: JSON? = nil, replicatedJob: Docker.Engine.ServiceSpec.Mode.ReplicatedJob? = nil, globalJob: JSON? = nil) {
            self.replicated = replicated
            self.global = global
            self.replicatedJob = replicatedJob
            self.globalJob = globalJob
        }
    }
}

extension Docker.Engine.ServiceSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateConfig: Hashable, Sendable, JSON.Coded {
        @Named("Parallelism")
        public var parallelism: Int64?
        @Named("Delay")
        public var delay: Int64?
        @Named("FailureAction")
        public var failureAction: Docker.Engine.ServiceSpec.UpdateConfig.FailureAction?
        @Named("Monitor")
        public var monitor: Int64?
        @Named("MaxFailureRatio")
        public var maxFailureRatio: Double?
        @Named("Order")
        public var order: Docker.Engine.ServiceSpec.UpdateConfig.Order?

        public init(
            parallelism: Int64? = nil,
            delay: Int64? = nil,
            failureAction: Docker.Engine.ServiceSpec.UpdateConfig.FailureAction? = nil,
            monitor: Int64? = nil,
            maxFailureRatio: Double? = nil,
            order: Docker.Engine.ServiceSpec.UpdateConfig.Order? = nil
        ) {
            self.parallelism = parallelism
            self.delay = delay
            self.failureAction = failureAction
            self.monitor = monitor
            self.maxFailureRatio = maxFailureRatio
            self.order = order
        }
    }
}

extension Docker.Engine.ServiceSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollbackConfig: Hashable, Sendable, JSON.Coded {
        @Named("Parallelism")
        public var parallelism: Int64?
        @Named("Delay")
        public var delay: Int64?
        @Named("FailureAction")
        public var failureAction: Docker.Engine.ServiceSpec.RollbackConfig.FailureAction?
        @Named("Monitor")
        public var monitor: Int64?
        @Named("MaxFailureRatio")
        public var maxFailureRatio: Double?
        @Named("Order")
        public var order: Docker.Engine.ServiceSpec.RollbackConfig.Order?

        public init(
            parallelism: Int64? = nil,
            delay: Int64? = nil,
            failureAction: Docker.Engine.ServiceSpec.RollbackConfig.FailureAction? = nil,
            monitor: Int64? = nil,
            maxFailureRatio: Double? = nil,
            order: Docker.Engine.ServiceSpec.RollbackConfig.Order? = nil
        ) {
            self.parallelism = parallelism
            self.delay = delay
            self.failureAction = failureAction
            self.monitor = monitor
            self.maxFailureRatio = maxFailureRatio
            self.order = order
        }
    }
}
