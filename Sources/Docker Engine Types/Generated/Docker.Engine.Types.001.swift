import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerSummary: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String?
        @Named("Names")
        public var names: [String]?
        @Named("Image")
        public var image: String?
        @Named("ImageID")
        public var imageID: String?
        @Named("ImageManifestDescriptor")
        public var imageManifestDescriptor: Docker.Engine.OCIDescriptor?
        @Named("Command")
        public var command: String?
        @Named("Created")
        public var created: Int64?
        @Named("Ports")
        public var ports: [Docker.Engine.PortSummary]?
        @Named("SizeRw")
        public var sizeRw: Int64?
        @Named("SizeRootFs")
        public var sizeRootFs: Int64?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("State")
        public var state: Docker.Engine.ContainerSummary.State?
        @Named("Status")
        public var status: String?
        @Named("HostConfig")
        public var hostConfig: Docker.Engine.ContainerSummary.HostConfig?
        @Named("NetworkSettings")
        public var networkSettings: Docker.Engine.ContainerSummary.NetworkSettings?
        @Named("Mounts")
        public var mounts: [Docker.Engine.MountPoint]?
        @Named("Health")
        public var health: Docker.Engine.ContainerSummary.Health?

        public init(
            id: String? = nil,
            names: [String]? = nil,
            image: String? = nil,
            imageID: String? = nil,
            imageManifestDescriptor: Docker.Engine.OCIDescriptor? = nil,
            command: String? = nil,
            created: Int64? = nil,
            ports: [Docker.Engine.PortSummary]? = nil,
            sizeRw: Int64? = nil,
            sizeRootFs: Int64? = nil,
            labels: [String: String]? = nil,
            state: Docker.Engine.ContainerSummary.State? = nil,
            status: String? = nil,
            hostConfig: Docker.Engine.ContainerSummary.HostConfig? = nil,
            networkSettings: Docker.Engine.ContainerSummary.NetworkSettings? = nil,
            mounts: [Docker.Engine.MountPoint]? = nil,
            health: Docker.Engine.ContainerSummary.Health? = nil
        ) {
            self.id = id
            self.names = names
            self.image = image
            self.imageID = imageID
            self.imageManifestDescriptor = imageManifestDescriptor
            self.command = command
            self.created = created
            self.ports = ports
            self.sizeRw = sizeRw
            self.sizeRootFs = sizeRootFs
            self.labels = labels
            self.state = state
            self.status = status
            self.hostConfig = hostConfig
            self.networkSettings = networkSettings
            self.mounts = mounts
            self.health = health
        }
    }
}

extension Docker.Engine.ContainerSummary.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "running": .running
            case "paused": .paused
            case "restarting": .restarting
            case "exited": .exited
            case "removing": .removing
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
        case .exited: "exited"
        case .removing: "removing"
        case .dead: "dead"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.ContainerSummary.Health.Status {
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

extension Docker.Engine.ContainerSummary.Health {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case starting
        case healthy
        case unhealthy
        case other(String)
    }
}

extension Docker.Engine.ContainerSummary {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case running
        case paused
        case restarting
        case exited
        case removing
        case dead
        case other(String)
    }
}

extension Docker.Engine.ContainerSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostConfig: Hashable, Sendable, JSON.Coded {
        @Named("NetworkMode")
        public var networkMode: String?
        @Named("Annotations")
        public var annotations: [String: String]?

        public init(networkMode: String? = nil, annotations: [String: String]? = nil) {
            self.networkMode = networkMode
            self.annotations = annotations
        }
    }
}

extension Docker.Engine.ContainerSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkSettings: Hashable, Sendable, JSON.Coded {
        @Named("Networks")
        public var networks: [String: Docker.Engine.EndpointSettings]?

        public init(networks: [String: Docker.Engine.EndpointSettings]? = nil) {
            self.networks = networks
        }
    }
}

extension Docker.Engine.ContainerSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Health: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: Docker.Engine.ContainerSummary.Health.Status?
        @Named("FailingStreak")
        public var failingStreak: Int64?

        public init(status: Docker.Engine.ContainerSummary.Health.Status? = nil, failingStreak: Int64? = nil) {
            self.status = status
            self.failingStreak = failingStreak
        }
    }
}
