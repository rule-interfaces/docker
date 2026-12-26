public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskStatus: Hashable, Sendable, JSON.Coded {
        @Named("Timestamp")
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("State")
        public var state: Docker.Engine.TaskStatus.State?
        @Named("Message")
        public var message: String?
        @Named("Err")
        public var err: String?
        @Named("ContainerStatus")
        public var containerStatus: Docker.Engine.ContainerStatus?
        @Named("PortStatus")
        public var portStatus: Docker.Engine.PortStatus?

        public init(
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Docker.Engine.TaskStatus.State? = nil,
            message: String? = nil,
            err: String? = nil,
            containerStatus: Docker.Engine.ContainerStatus? = nil,
            portStatus: Docker.Engine.PortStatus? = nil
        ) {
            self.timestamp = timestamp
            self.state = state
            self.message = message
            self.err = err
            self.containerStatus = containerStatus
            self.portStatus = portStatus
        }
    }
}

extension Docker.Engine.TaskStatus.State {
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

extension Docker.Engine.TaskStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
