public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Task: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var id: String?
        @Named("Version")
        public var version: Docker.Engine.ObjectVersion?
        @Named("CreatedAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("UpdatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Name")
        public var name: String?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("Spec")
        public var spec: Docker.Engine.TaskSpec?
        @Named("ServiceID")
        public var serviceId: String?
        @Named("Slot")
        public var slot: Int64?
        @Named("NodeID")
        public var nodeId: String?
        @Named("AssignedGenericResources")
        public var assignedGenericResources: [Docker.Engine.Task.AssignedGenericResources]?
        @Named("Status")
        public var status: Docker.Engine.TaskStatus?
        @Named("DesiredState")
        public var desiredState: Docker.Engine.Task.DesiredState?
        @Named("JobIteration")
        public var jobIteration: Docker.Engine.ObjectVersion?
        @Named("NetworksAttachments")
        public var networksAttachments: [Docker.Engine.NetworkAttachment]?

        public init(
            id: String? = nil,
            version: Docker.Engine.ObjectVersion? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            labels: [String: String]? = nil,
            spec: Docker.Engine.TaskSpec? = nil,
            serviceId: String? = nil,
            slot: Int64? = nil,
            nodeId: String? = nil,
            assignedGenericResources: [Docker.Engine.Task.AssignedGenericResources]? = nil,
            status: Docker.Engine.TaskStatus? = nil,
            desiredState: Docker.Engine.Task.DesiredState? = nil,
            jobIteration: Docker.Engine.ObjectVersion? = nil,
            networksAttachments: [Docker.Engine.NetworkAttachment]? = nil
        ) {
            self.id = id
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.name = name
            self.labels = labels
            self.spec = spec
            self.serviceId = serviceId
            self.slot = slot
            self.nodeId = nodeId
            self.assignedGenericResources = assignedGenericResources
            self.status = status
            self.desiredState = desiredState
            self.jobIteration = jobIteration
            self.networksAttachments = networksAttachments
        }
    }
}

extension Docker.Engine.Task.AssignedGenericResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamedResourceSpec: Hashable, Sendable, JSON.Coded {
        @Named("Kind")
        public var kind: String?
        @Named("Value")
        public var value: String?

        public init(kind: String? = nil, value: String? = nil) {
            self.kind = kind
            self.value = value
        }
    }
}

extension Docker.Engine.Task.AssignedGenericResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscreteResourceSpec: Hashable, Sendable, JSON.Coded {
        @Named("Kind")
        public var kind: String?
        @Named("Value")
        public var value: Int64?

        public init(kind: String? = nil, value: Int64? = nil) {
            self.kind = kind
            self.value = value
        }
    }
}

extension Docker.Engine.Task.DesiredState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new": .new
            case "allocated": .allocated
            case "pending": .pending
            case "assigned": .assigned
            case "accepted": .accepted
            case "preparing": .preparing
            case "ready": .ready
            case "starting": .starting
            case "running": .running
            case "complete": .complete
            case "shutdown": .shutdown
            case "failed": .failed
            case "rejected": .rejected
            case "remove": .remove
            case "orphaned": .orphaned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "new"
        case .allocated: "allocated"
        case .pending: "pending"
        case .assigned: "assigned"
        case .accepted: "accepted"
        case .preparing: "preparing"
        case .ready: "ready"
        case .starting: "starting"
        case .running: "running"
        case .complete: "complete"
        case .shutdown: "shutdown"
        case .failed: "failed"
        case .rejected: "rejected"
        case .remove: "remove"
        case .orphaned: "orphaned"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.Task {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignedGenericResources: Hashable, Sendable, JSON.Coded {
        @Named("NamedResourceSpec")
        public var namedResourceSpec: Docker.Engine.Task.AssignedGenericResources.NamedResourceSpec?
        @Named("DiscreteResourceSpec")
        public var discreteResourceSpec: Docker.Engine.Task.AssignedGenericResources.DiscreteResourceSpec?

        public init(
            namedResourceSpec: Docker.Engine.Task.AssignedGenericResources.NamedResourceSpec? = nil,
            discreteResourceSpec: Docker.Engine.Task.AssignedGenericResources.DiscreteResourceSpec? = nil
        ) {
            self.namedResourceSpec = namedResourceSpec
            self.discreteResourceSpec = discreteResourceSpec
        }
    }
}

extension Docker.Engine.Task {
    public enum DesiredState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case allocated
        case pending
        case assigned
        case accepted
        case preparing
        case ready
        case starting
        case running
        case complete
        case shutdown
        case failed
        case rejected
        case remove
        case orphaned
        case other(String)
    }
}
