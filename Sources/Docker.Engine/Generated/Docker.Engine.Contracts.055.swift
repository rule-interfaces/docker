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

extension DockerEngineContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var create: DockerEngineContracts.API.Services.Create { get }
            var logs: DockerEngineContracts.API.Services.Logs { get }
            func list(_ query: DockerEngineContracts.API.Services.Request.ListQuery) async throws(Docker.Engine.Failure) -> [Docker.Engine.Service]
            func get(id: String, _ query: DockerEngineContracts.API.Services.Request.GetQuery) async throws(Docker.Engine.Failure) -> Docker.Engine.Service
            func delete(id: String) async throws(Docker.Engine.Failure)
            func update(
                id: String,
                _ query: DockerEngineContracts.API.Services.Request.UpdateQuery,
                _ headers: DockerEngineContracts.API.Services.Request.UpdateHeaders,
                _ request: DockerEngineContracts.API.Services.Request.Update
            ) async throws(Docker.Engine.Failure) -> Docker.Engine.ServiceUpdateResponse
        }
    }
}

extension DockerEngineContracts.API.Services: HTTP.Interface {}

extension DockerEngineContracts.API.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/services"
        HTTP.Query.form(DockerEngineContracts.API.Services.Request.ListQuery.self)
    }
}

extension DockerEngineContracts.API.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/services"
        \.id
        HTTP.Query.form(DockerEngineContracts.API.Services.Request.GetQuery.self)
    }
}

extension DockerEngineContracts.API.Services.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1.56/services"
        \.id
    }
}

extension DockerEngineContracts.API.Services.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/services"
        \.id
        "update"
        HTTP.Query.form(DockerEngineContracts.API.Services.Request.UpdateQuery.self)
        HTTP.Header.record(DockerEngineContracts.API.Services.Request.UpdateHeaders.self)
        HTTP.Body.json(DockerEngineContracts.API.Services.Request.Update.self)
    }
}

extension DockerEngineContracts.API.Services {
    public enum Request {}
}

extension DockerEngineContracts.API.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filters: String?
        public var status: Bool?

        public init(filters: String? = nil, status: Bool? = nil) {
            self.filters = filters
            self.status = status
        }
    }
}

extension DockerEngineContracts.API.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("insertDefaults")
        public var insertDefaults: Bool?

        public init(insertDefaults: Bool? = nil) {
            self.insertDefaults = insertDefaults
        }
    }
}

extension DockerEngineContracts.API.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var version: Int64
        @Named("registryAuthFrom")
        public var registryAuthFrom: DockerEngineContracts.API.Services.Request.UpdateQuery.RegistryAuthFrom?
        public var rollback: String?

        public init(version: Int64, registryAuthFrom: DockerEngineContracts.API.Services.Request.UpdateQuery.RegistryAuthFrom? = nil, rollback: String? = nil) {
            self.version = version
            self.registryAuthFrom = registryAuthFrom
            self.rollback = rollback
        }
    }
}

extension DockerEngineContracts.API.Services.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRegistryAuth: String?

        public init(xRegistryAuth: String? = nil) {
            self.xRegistryAuth = xRegistryAuth
        }
    }
}

extension DockerEngineContracts.API.Services.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("TaskTemplate")
        public var taskTemplate: Docker.Engine.TaskSpec?
        @Named("Mode")
        public var mode: DockerEngineContracts.API.Services.Request.Update.Mode?
        @Named("UpdateConfig")
        public var updateConfig: DockerEngineContracts.API.Services.Request.Update.UpdateConfig?
        @Named("RollbackConfig")
        public var rollbackConfig: DockerEngineContracts.API.Services.Request.Update.RollbackConfig?
        @Named("Networks")
        public var networks: [Docker.Engine.NetworkAttachmentConfig]?
        @Named("EndpointSpec")
        public var endpointSpec: Docker.Engine.EndpointSpec?

        public init(
            name: String? = nil,
            labels: [String: String]? = nil,
            taskTemplate: Docker.Engine.TaskSpec? = nil,
            mode: DockerEngineContracts.API.Services.Request.Update.Mode? = nil,
            updateConfig: DockerEngineContracts.API.Services.Request.Update.UpdateConfig? = nil,
            rollbackConfig: DockerEngineContracts.API.Services.Request.Update.RollbackConfig? = nil,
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

extension DockerEngineContracts.API.Services.Request.UpdateQuery.RegistryAuthFrom {
    public var description: String { rawValue }
}

extension DockerEngineContracts.API.Services.Request.UpdateQuery {
    public enum RegistryAuthFrom: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case spec
        case previousSpec = "previous-spec"
    }
}

extension DockerEngineContracts.API.Services.Request.UpdateHeaders {
    public static var names: [String] { ["X-Registry-Auth"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRegistryAuth: values.xRegistryAuth)
    }

    public var values: Values { .init(xRegistryAuth: xRegistryAuth) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DockerEngineContracts.API.Services.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Registry-Auth")
        public var xRegistryAuth: String?

        public init(xRegistryAuth: String? = nil) {
            self.xRegistryAuth = xRegistryAuth
        }
    }
}

extension DockerEngineContracts.API.Services.Request.Update.Mode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replicated: Hashable, Sendable, JSON.Coded {
        @Named("Replicas")
        public var replicas: Int64?

        public init(replicas: Int64? = nil) {
            self.replicas = replicas
        }
    }
}

extension DockerEngineContracts.API.Services.Request.Update.Mode {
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

extension DockerEngineContracts.API.Services.Request.Update.UpdateConfig.FailureAction {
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

extension DockerEngineContracts.API.Services.Request.Update.UpdateConfig.Order {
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

extension DockerEngineContracts.API.Services.Request.Update.UpdateConfig {
    public enum FailureAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case pause
        case rollback
        case other(String)
    }
}

extension DockerEngineContracts.API.Services.Request.Update.UpdateConfig {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stopFirst
        case startFirst
        case other(String)
    }
}

extension DockerEngineContracts.API.Services.Request.Update.RollbackConfig.FailureAction {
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

extension DockerEngineContracts.API.Services.Request.Update.RollbackConfig.Order {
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

extension DockerEngineContracts.API.Services.Request.Update.RollbackConfig {
    public enum FailureAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case pause
        case other(String)
    }
}

extension DockerEngineContracts.API.Services.Request.Update.RollbackConfig {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stopFirst
        case startFirst
        case other(String)
    }
}

extension DockerEngineContracts.API.Services.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mode: Hashable, Sendable, JSON.Coded {
        @Named("Replicated")
        public var replicated: DockerEngineContracts.API.Services.Request.Update.Mode.Replicated?
        @Named("Global")
        public var global: JSON?
        @Named("ReplicatedJob")
        public var replicatedJob: DockerEngineContracts.API.Services.Request.Update.Mode.ReplicatedJob?
        @Named("GlobalJob")
        public var globalJob: JSON?

        public init(
            replicated: DockerEngineContracts.API.Services.Request.Update.Mode.Replicated? = nil,
            global: JSON? = nil,
            replicatedJob: DockerEngineContracts.API.Services.Request.Update.Mode.ReplicatedJob? = nil,
            globalJob: JSON? = nil
        ) {
            self.replicated = replicated
            self.global = global
            self.replicatedJob = replicatedJob
            self.globalJob = globalJob
        }
    }
}

extension DockerEngineContracts.API.Services.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateConfig: Hashable, Sendable, JSON.Coded {
        @Named("Parallelism")
        public var parallelism: Int64?
        @Named("Delay")
        public var delay: Int64?
        @Named("FailureAction")
        public var failureAction: DockerEngineContracts.API.Services.Request.Update.UpdateConfig.FailureAction?
        @Named("Monitor")
        public var monitor: Int64?
        @Named("MaxFailureRatio")
        public var maxFailureRatio: Double?
        @Named("Order")
        public var order: DockerEngineContracts.API.Services.Request.Update.UpdateConfig.Order?

        public init(
            parallelism: Int64? = nil,
            delay: Int64? = nil,
            failureAction: DockerEngineContracts.API.Services.Request.Update.UpdateConfig.FailureAction? = nil,
            monitor: Int64? = nil,
            maxFailureRatio: Double? = nil,
            order: DockerEngineContracts.API.Services.Request.Update.UpdateConfig.Order? = nil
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

extension DockerEngineContracts.API.Services.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollbackConfig: Hashable, Sendable, JSON.Coded {
        @Named("Parallelism")
        public var parallelism: Int64?
        @Named("Delay")
        public var delay: Int64?
        @Named("FailureAction")
        public var failureAction: DockerEngineContracts.API.Services.Request.Update.RollbackConfig.FailureAction?
        @Named("Monitor")
        public var monitor: Int64?
        @Named("MaxFailureRatio")
        public var maxFailureRatio: Double?
        @Named("Order")
        public var order: DockerEngineContracts.API.Services.Request.Update.RollbackConfig.Order?

        public init(
            parallelism: Int64? = nil,
            delay: Int64? = nil,
            failureAction: DockerEngineContracts.API.Services.Request.Update.RollbackConfig.FailureAction? = nil,
            monitor: Int64? = nil,
            maxFailureRatio: Double? = nil,
            order: DockerEngineContracts.API.Services.Request.Update.RollbackConfig.Order? = nil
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
