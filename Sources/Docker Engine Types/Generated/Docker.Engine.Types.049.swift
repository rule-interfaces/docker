public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var iD: String?
        @Named("Version")
        public var version: Docker.Engine.ObjectVersion?
        @Named("CreatedAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("UpdatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Spec")
        public var spec: Docker.Engine.ServiceSpec?
        @Named("Endpoint")
        public var endpoint: Docker.Engine.Service.Endpoint?
        @Named("UpdateStatus")
        public var updateStatus: Docker.Engine.Service.UpdateStatus?
        @Named("ServiceStatus")
        public var serviceStatus: Docker.Engine.Service.ServiceStatus?
        @Named("JobStatus")
        public var jobStatus: Docker.Engine.Service.JobStatus?

        public init(
            iD: String? = nil,
            version: Docker.Engine.ObjectVersion? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            spec: Docker.Engine.ServiceSpec? = nil,
            endpoint: Docker.Engine.Service.Endpoint? = nil,
            updateStatus: Docker.Engine.Service.UpdateStatus? = nil,
            serviceStatus: Docker.Engine.Service.ServiceStatus? = nil,
            jobStatus: Docker.Engine.Service.JobStatus? = nil
        ) {
            self.iD = iD
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.spec = spec
            self.endpoint = endpoint
            self.updateStatus = updateStatus
            self.serviceStatus = serviceStatus
            self.jobStatus = jobStatus
        }
    }
}

extension Docker.Engine.Service.Endpoint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VirtualIPs: Hashable, Sendable, JSON.Coded {
        @Named("NetworkID")
        public var networkID: String?
        @Named("Addr")
        public var addr: String?

        public init(networkID: String? = nil, addr: String? = nil) {
            self.networkID = networkID
            self.addr = addr
        }
    }
}

extension Docker.Engine.Service.UpdateStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "updating": .updating
            case "paused": .paused
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .updating: "updating"
        case .paused: "paused"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.Service.UpdateStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case updating
        case paused
        case completed
        case other(String)
    }
}

extension Docker.Engine.Service {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Endpoint: Hashable, Sendable, JSON.Coded {
        @Named("Spec")
        public var spec: Docker.Engine.EndpointSpec?
        @Named("Ports")
        public var ports: [Docker.Engine.EndpointPortConfig]?
        @Named("VirtualIPs")
        public var virtualIPs: [Docker.Engine.Service.Endpoint.VirtualIPs]?

        public init(spec: Docker.Engine.EndpointSpec? = nil, ports: [Docker.Engine.EndpointPortConfig]? = nil, virtualIPs: [Docker.Engine.Service.Endpoint.VirtualIPs]? = nil) {
            self.spec = spec
            self.ports = ports
            self.virtualIPs = virtualIPs
        }
    }
}

extension Docker.Engine.Service {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateStatus: Hashable, Sendable, JSON.Coded {
        @Named("State")
        public var state: Docker.Engine.Service.UpdateStatus.State?
        @Named("StartedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("CompletedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Message")
        public var message: String?

        public init(
            state: Docker.Engine.Service.UpdateStatus.State? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            message: String? = nil
        ) {
            self.state = state
            self.startedAt = startedAt
            self.completedAt = completedAt
            self.message = message
        }
    }
}

extension Docker.Engine.Service {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceStatus: Hashable, Sendable, JSON.Coded {
        @Named("RunningTasks")
        public var runningTasks: UInt64?
        @Named("DesiredTasks")
        public var desiredTasks: UInt64?
        @Named("CompletedTasks")
        public var completedTasks: UInt64?

        public init(runningTasks: UInt64? = nil, desiredTasks: UInt64? = nil, completedTasks: UInt64? = nil) {
            self.runningTasks = runningTasks
            self.desiredTasks = desiredTasks
            self.completedTasks = completedTasks
        }
    }
}

extension Docker.Engine.Service {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobStatus: Hashable, Sendable, JSON.Coded {
        @Named("JobIteration")
        public var jobIteration: Docker.Engine.ObjectVersion?
        @Named("LastExecution")
        public var lastExecution: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(jobIteration: Docker.Engine.ObjectVersion? = nil, lastExecution: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.jobIteration = jobIteration
            self.lastExecution = lastExecution
        }
    }
}
