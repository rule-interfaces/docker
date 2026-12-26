import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterVolumeSpec: Hashable, Sendable, JSON.Coded {
        @Named("Group")
        public var group: String?
        @Named("AccessMode")
        public var accessMode: Docker.Engine.ClusterVolumeSpec.AccessMode?

        public init(group: String? = nil, accessMode: Docker.Engine.ClusterVolumeSpec.AccessMode? = nil) {
            self.group = group
            self.accessMode = accessMode
        }
    }
}

extension Docker.Engine.ClusterVolumeSpec.AccessMode.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "single": .single
            case "multi": .multi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .single: "single"
        case .multi: "multi"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.ClusterVolumeSpec.AccessMode.Sharing {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "readonly": .readonly
            case "onewriter": .onewriter
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .readonly: "readonly"
        case .onewriter: "onewriter"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.ClusterVolumeSpec.AccessMode.Availability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pause": .pause
            case "drain": .drain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pause: "pause"
        case .drain: "drain"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.ClusterVolumeSpec.AccessMode {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case single
        case multi
        case other(String)
    }
}

extension Docker.Engine.ClusterVolumeSpec.AccessMode {
    public enum Sharing: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case readonly
        case onewriter
        case all
        case other(String)
    }
}

extension Docker.Engine.ClusterVolumeSpec.AccessMode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Secrets: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String?
        @Named("Secret")
        public var secret: String?

        public init(key: String? = nil, secret: String? = nil) {
            self.key = key
            self.secret = secret
        }
    }
}

extension Docker.Engine.ClusterVolumeSpec.AccessMode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessibilityRequirements: Hashable, Sendable, JSON.Coded {
        @Named("Requisite")
        public var requisite: [Docker.Engine.Topology]?
        @Named("Preferred")
        public var preferred: [Docker.Engine.Topology]?

        public init(requisite: [Docker.Engine.Topology]? = nil, preferred: [Docker.Engine.Topology]? = nil) {
            self.requisite = requisite
            self.preferred = preferred
        }
    }
}

extension Docker.Engine.ClusterVolumeSpec.AccessMode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapacityRange: Hashable, Sendable, JSON.Coded {
        @Named("RequiredBytes")
        public var requiredBytes: Int64?
        @Named("LimitBytes")
        public var limitBytes: Int64?

        public init(requiredBytes: Int64? = nil, limitBytes: Int64? = nil) {
            self.requiredBytes = requiredBytes
            self.limitBytes = limitBytes
        }
    }
}

extension Docker.Engine.ClusterVolumeSpec.AccessMode {
    public enum Availability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pause
        case drain
        case other(String)
    }
}

extension Docker.Engine.ClusterVolumeSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessMode: Hashable, Sendable, JSON.Coded {
        @Named("Scope")
        public var scope: Docker.Engine.ClusterVolumeSpec.AccessMode.Scope?
        @Named("Sharing")
        public var sharing: Docker.Engine.ClusterVolumeSpec.AccessMode.Sharing?
        @Named("MountVolume")
        public var mountVolume: JSON?
        @Named("Secrets")
        public var secrets: [Docker.Engine.ClusterVolumeSpec.AccessMode.Secrets]?
        @Named("AccessibilityRequirements")
        public var accessibilityRequirements: Docker.Engine.ClusterVolumeSpec.AccessMode.AccessibilityRequirements?
        @Named("CapacityRange")
        public var capacityRange: Docker.Engine.ClusterVolumeSpec.AccessMode.CapacityRange?
        @Named("Availability")
        public var availability: Docker.Engine.ClusterVolumeSpec.AccessMode.Availability?

        public init(
            scope: Docker.Engine.ClusterVolumeSpec.AccessMode.Scope? = nil,
            sharing: Docker.Engine.ClusterVolumeSpec.AccessMode.Sharing? = nil,
            mountVolume: JSON? = nil,
            secrets: [Docker.Engine.ClusterVolumeSpec.AccessMode.Secrets]? = nil,
            accessibilityRequirements: Docker.Engine.ClusterVolumeSpec.AccessMode.AccessibilityRequirements? = nil,
            capacityRange: Docker.Engine.ClusterVolumeSpec.AccessMode.CapacityRange? = nil,
            availability: Docker.Engine.ClusterVolumeSpec.AccessMode.Availability? = nil
        ) {
            self.scope = scope
            self.sharing = sharing
            self.mountVolume = mountVolume
            self.secrets = secrets
            self.accessibilityRequirements = accessibilityRequirements
            self.capacityRange = capacityRange
            self.availability = availability
        }
    }
}
