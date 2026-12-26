import Coder_Macros
public import Docker_Engine_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DockerEngineContracts.API.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: DockerEngineContracts.API.Services.Create.Request.CreateHeaders,
                _ request: DockerEngineContracts.API.Services.Create.Request.Create
            ) async throws(Docker.Engine.Failure) -> Docker.Engine.ServiceCreateResponse
        }
    }
}

extension DockerEngineContracts.API.Services.Create: HTTP.Interface {}

extension DockerEngineContracts.API.Services.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/services/create"
        HTTP.Header.record(DockerEngineContracts.API.Services.Create.Request.CreateHeaders.self)
        HTTP.Body.json(DockerEngineContracts.API.Services.Create.Request.Create.self)
    }
}

extension DockerEngineContracts.API.Services.Create {
    public enum Request {}
}

extension DockerEngineContracts.API.Services.Create.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRegistryAuth: String?

        public init(xRegistryAuth: String? = nil) {
            self.xRegistryAuth = xRegistryAuth
        }
    }
}

extension DockerEngineContracts.API.Services.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("TaskTemplate")
        public var taskTemplate: Docker.Engine.TaskSpec?
        @Named("Mode")
        public var mode: DockerEngineContracts.API.Services.Create.Request.Create.Mode?
        @Named("UpdateConfig")
        public var updateConfig: DockerEngineContracts.API.Services.Create.Request.Create.UpdateConfig?
        @Named("RollbackConfig")
        public var rollbackConfig: DockerEngineContracts.API.Services.Create.Request.Create.RollbackConfig?
        @Named("Networks")
        public var networks: [Docker.Engine.NetworkAttachmentConfig]?
        @Named("EndpointSpec")
        public var endpointSpec: Docker.Engine.EndpointSpec?

        public init(
            name: String? = nil,
            labels: [String: String]? = nil,
            taskTemplate: Docker.Engine.TaskSpec? = nil,
            mode: DockerEngineContracts.API.Services.Create.Request.Create.Mode? = nil,
            updateConfig: DockerEngineContracts.API.Services.Create.Request.Create.UpdateConfig? = nil,
            rollbackConfig: DockerEngineContracts.API.Services.Create.Request.Create.RollbackConfig? = nil,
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

extension DockerEngineContracts.API.Services.Create.Request.CreateHeaders {
    public static var names: [String] { ["X-Registry-Auth"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRegistryAuth: values.xRegistryAuth)
    }

    public var values: Values { .init(xRegistryAuth: xRegistryAuth) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DockerEngineContracts.API.Services.Create.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Registry-Auth")
        public var xRegistryAuth: String?

        public init(xRegistryAuth: String? = nil) {
            self.xRegistryAuth = xRegistryAuth
        }
    }
}

extension DockerEngineContracts.API.Services.Create.Request.Create.Mode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replicated: Hashable, Sendable, JSON.Coded {
        @Named("Replicas")
        public var replicas: Int64?

        public init(replicas: Int64? = nil) {
            self.replicas = replicas
        }
    }
}

extension DockerEngineContracts.API.Services.Create.Request.Create.Mode {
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

extension DockerEngineContracts.API.Services.Create.Request.Create.UpdateConfig.FailureAction {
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

extension DockerEngineContracts.API.Services.Create.Request.Create.UpdateConfig.Order {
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

extension DockerEngineContracts.API.Services.Create.Request.Create.UpdateConfig {
    public enum FailureAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case pause
        case rollback
        case other(String)
    }
}

extension DockerEngineContracts.API.Services.Create.Request.Create.UpdateConfig {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stopFirst
        case startFirst
        case other(String)
    }
}

extension DockerEngineContracts.API.Services.Create.Request.Create.RollbackConfig.FailureAction {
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

extension DockerEngineContracts.API.Services.Create.Request.Create.RollbackConfig.Order {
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

extension DockerEngineContracts.API.Services.Create.Request.Create.RollbackConfig {
    public enum FailureAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case pause
        case other(String)
    }
}

extension DockerEngineContracts.API.Services.Create.Request.Create.RollbackConfig {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stopFirst
        case startFirst
        case other(String)
    }
}

extension DockerEngineContracts.API.Services.Create.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mode: Hashable, Sendable, JSON.Coded {
        @Named("Replicated")
        public var replicated: DockerEngineContracts.API.Services.Create.Request.Create.Mode.Replicated?
        @Named("Global")
        public var global: JSON?
        @Named("ReplicatedJob")
        public var replicatedJob: DockerEngineContracts.API.Services.Create.Request.Create.Mode.ReplicatedJob?
        @Named("GlobalJob")
        public var globalJob: JSON?

        public init(
            replicated: DockerEngineContracts.API.Services.Create.Request.Create.Mode.Replicated? = nil,
            global: JSON? = nil,
            replicatedJob: DockerEngineContracts.API.Services.Create.Request.Create.Mode.ReplicatedJob? = nil,
            globalJob: JSON? = nil
        ) {
            self.replicated = replicated
            self.global = global
            self.replicatedJob = replicatedJob
            self.globalJob = globalJob
        }
    }
}

extension DockerEngineContracts.API.Services.Create.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateConfig: Hashable, Sendable, JSON.Coded {
        @Named("Parallelism")
        public var parallelism: Int64?
        @Named("Delay")
        public var delay: Int64?
        @Named("FailureAction")
        public var failureAction: DockerEngineContracts.API.Services.Create.Request.Create.UpdateConfig.FailureAction?
        @Named("Monitor")
        public var monitor: Int64?
        @Named("MaxFailureRatio")
        public var maxFailureRatio: Double?
        @Named("Order")
        public var order: DockerEngineContracts.API.Services.Create.Request.Create.UpdateConfig.Order?

        public init(
            parallelism: Int64? = nil,
            delay: Int64? = nil,
            failureAction: DockerEngineContracts.API.Services.Create.Request.Create.UpdateConfig.FailureAction? = nil,
            monitor: Int64? = nil,
            maxFailureRatio: Double? = nil,
            order: DockerEngineContracts.API.Services.Create.Request.Create.UpdateConfig.Order? = nil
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

extension DockerEngineContracts.API.Services.Create.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollbackConfig: Hashable, Sendable, JSON.Coded {
        @Named("Parallelism")
        public var parallelism: Int64?
        @Named("Delay")
        public var delay: Int64?
        @Named("FailureAction")
        public var failureAction: DockerEngineContracts.API.Services.Create.Request.Create.RollbackConfig.FailureAction?
        @Named("Monitor")
        public var monitor: Int64?
        @Named("MaxFailureRatio")
        public var maxFailureRatio: Double?
        @Named("Order")
        public var order: DockerEngineContracts.API.Services.Create.Request.Create.RollbackConfig.Order?

        public init(
            parallelism: Int64? = nil,
            delay: Int64? = nil,
            failureAction: DockerEngineContracts.API.Services.Create.Request.Create.RollbackConfig.FailureAction? = nil,
            monitor: Int64? = nil,
            maxFailureRatio: Double? = nil,
            order: DockerEngineContracts.API.Services.Create.Request.Create.RollbackConfig.Order? = nil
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
