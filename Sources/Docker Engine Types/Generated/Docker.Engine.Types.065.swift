import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mount: Hashable, Sendable, JSON.Coded {
        @Named("Target")
        public var target: String?
        @Named("Source")
        public var source: String?
        @Named("Type")
        public var type: String?
        @Named("ReadOnly")
        public var readOnly: Bool?
        @Named("Consistency")
        public var consistency: String?
        @Named("BindOptions")
        public var bindOptions: Docker.Engine.Mount.BindOptions?
        @Named("VolumeOptions")
        public var volumeOptions: Docker.Engine.Mount.VolumeOptions?
        @Named("ImageOptions")
        public var imageOptions: Docker.Engine.Mount.ImageOptions?
        @Named("TmpfsOptions")
        public var tmpfsOptions: Docker.Engine.Mount.TmpfsOptions?

        public init(
            target: String? = nil,
            source: String? = nil,
            type: String? = nil,
            readOnly: Bool? = nil,
            consistency: String? = nil,
            bindOptions: Docker.Engine.Mount.BindOptions? = nil,
            volumeOptions: Docker.Engine.Mount.VolumeOptions? = nil,
            imageOptions: Docker.Engine.Mount.ImageOptions? = nil,
            tmpfsOptions: Docker.Engine.Mount.TmpfsOptions? = nil
        ) {
            self.target = target
            self.source = source
            self.type = type
            self.readOnly = readOnly
            self.consistency = consistency
            self.bindOptions = bindOptions
            self.volumeOptions = volumeOptions
            self.imageOptions = imageOptions
            self.tmpfsOptions = tmpfsOptions
        }
    }
}

extension Docker.Engine.Mount.BindOptions.Propagation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "private": .`private`
            case "rprivate": .rprivate
            case "shared": .shared
            case "rshared": .rshared
            case "slave": .slave
            case "rslave": .rslave
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`private`: "private"
        case .rprivate: "rprivate"
        case .shared: "shared"
        case .rshared: "rshared"
        case .slave: "slave"
        case .rslave: "rslave"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.Mount.BindOptions {
    public enum Propagation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `private`
        case rprivate
        case shared
        case rshared
        case slave
        case rslave
        case other(String)
    }
}

extension Docker.Engine.Mount.VolumeOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DriverConfig: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Options")
        public var options: [String: String]?

        public init(name: String? = nil, options: [String: String]? = nil) {
            self.name = name
            self.options = options
        }
    }
}

extension Docker.Engine.Mount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BindOptions: Hashable, Sendable, JSON.Coded {
        @Named("Propagation")
        public var propagation: Docker.Engine.Mount.BindOptions.Propagation?
        @Named("NonRecursive")
        public var nonRecursive: Bool?
        @Named("CreateMountpoint")
        public var createMountpoint: Bool?
        @Named("ReadOnlyNonRecursive")
        public var readOnlyNonRecursive: Bool?
        @Named("ReadOnlyForceRecursive")
        public var readOnlyForceRecursive: Bool?

        public init(
            propagation: Docker.Engine.Mount.BindOptions.Propagation? = nil,
            nonRecursive: Bool? = nil,
            createMountpoint: Bool? = nil,
            readOnlyNonRecursive: Bool? = nil,
            readOnlyForceRecursive: Bool? = nil
        ) {
            self.propagation = propagation
            self.nonRecursive = nonRecursive
            self.createMountpoint = createMountpoint
            self.readOnlyNonRecursive = readOnlyNonRecursive
            self.readOnlyForceRecursive = readOnlyForceRecursive
        }
    }
}

extension Docker.Engine.Mount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VolumeOptions: Hashable, Sendable, JSON.Coded {
        @Named("NoCopy")
        public var noCopy: Bool?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("DriverConfig")
        public var driverConfig: Docker.Engine.Mount.VolumeOptions.DriverConfig?
        @Named("Subpath")
        public var subpath: String?

        public init(noCopy: Bool? = nil, labels: [String: String]? = nil, driverConfig: Docker.Engine.Mount.VolumeOptions.DriverConfig? = nil, subpath: String? = nil) {
            self.noCopy = noCopy
            self.labels = labels
            self.driverConfig = driverConfig
            self.subpath = subpath
        }
    }
}

extension Docker.Engine.Mount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageOptions: Hashable, Sendable, JSON.Coded {
        @Named("Subpath")
        public var subpath: String?

        public init(subpath: String? = nil) {
            self.subpath = subpath
        }
    }
}

extension Docker.Engine.Mount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TmpfsOptions: Hashable, Sendable, JSON.Coded {
        @Named("SizeBytes")
        public var sizeBytes: Int64?
        @Named("Mode")
        public var mode: Int64?
        @Named("Options")
        public var options: [[String]]?

        public init(sizeBytes: Int64? = nil, mode: Int64? = nil, options: [[String]]? = nil) {
            self.sizeBytes = sizeBytes
            self.mode = mode
            self.options = options
        }
    }
}
