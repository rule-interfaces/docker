import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerState: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: Docker.Engine.ContainerState.Status?
        @Named("Running")
        public var running: Bool?
        @Named("Paused")
        public var paused: Bool?
        @Named("Restarting")
        public var restarting: Bool?
        @Named("OOMKilled")
        public var oOMKilled: Bool?
        @Named("Dead")
        public var dead: Bool?
        @Named("Pid")
        public var pid: Int64?
        @Named("ExitCode")
        public var exitCode: Int64?
        @Named("Error")
        public var error: String?
        @Named("StartedAt")
        public var startedAt: String?
        @Named("FinishedAt")
        public var finishedAt: String?
        @Named("Health")
        public var health: Docker.Engine.Health?

        public init(
            status: Docker.Engine.ContainerState.Status? = nil,
            running: Bool? = nil,
            paused: Bool? = nil,
            restarting: Bool? = nil,
            oOMKilled: Bool? = nil,
            dead: Bool? = nil,
            pid: Int64? = nil,
            exitCode: Int64? = nil,
            error: String? = nil,
            startedAt: String? = nil,
            finishedAt: String? = nil,
            health: Docker.Engine.Health? = nil
        ) {
            self.status = status
            self.running = running
            self.paused = paused
            self.restarting = restarting
            self.oOMKilled = oOMKilled
            self.dead = dead
            self.pid = pid
            self.exitCode = exitCode
            self.error = error
            self.startedAt = startedAt
            self.finishedAt = finishedAt
            self.health = health
        }
    }
}

extension Docker.Engine.ContainerState.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "running": .running
            case "paused": .paused
            case "restarting": .restarting
            case "removing": .removing
            case "exited": .exited
            case "dead": .dead
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .running: "running"
        case .paused: "paused"
        case .restarting: "restarting"
        case .removing: "removing"
        case .exited: "exited"
        case .dead: "dead"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.ContainerState {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case running
        case paused
        case restarting
        case removing
        case exited
        case dead
        case other(String)
    }
}
