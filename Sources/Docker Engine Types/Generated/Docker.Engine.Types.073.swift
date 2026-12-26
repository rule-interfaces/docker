import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageManifestSummary: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var iD: String
        @Named("Descriptor")
        public var descriptor: Docker.Engine.OCIDescriptor
        @Named("Available")
        public var available: Bool
        @Named("Size")
        public var size: Docker.Engine.ImageManifestSummary.Size
        @Named("Kind")
        public var kind: Docker.Engine.ImageManifestSummary.Kind
        @Named("ImageData")
        public var imageData: Docker.Engine.ImageManifestSummary.ImageData?
        @Named("AttestationData")
        public var attestationData: Docker.Engine.ImageManifestSummary.AttestationData?

        public init(
            iD: String,
            descriptor: Docker.Engine.OCIDescriptor,
            available: Bool,
            size: Docker.Engine.ImageManifestSummary.Size,
            kind: Docker.Engine.ImageManifestSummary.Kind,
            imageData: Docker.Engine.ImageManifestSummary.ImageData? = nil,
            attestationData: Docker.Engine.ImageManifestSummary.AttestationData? = nil
        ) {
            self.iD = iD
            self.descriptor = descriptor
            self.available = available
            self.size = size
            self.kind = kind
            self.imageData = imageData
            self.attestationData = attestationData
        }
    }
}

extension Docker.Engine.ImageManifestSummary.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image": .image
            case "attestation": .attestation
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .image: "image"
        case .attestation: "attestation"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.ImageManifestSummary.ImageData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Size: Hashable, Sendable, JSON.Coded {
        @Named("Unpacked")
        public var unpacked: Int64

        public init(unpacked: Int64) {
            self.unpacked = unpacked
        }
    }
}

extension Docker.Engine.ImageManifestSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Size: Hashable, Sendable, JSON.Coded {
        @Named("Total")
        public var total: Int64
        @Named("Content")
        public var content: Int64

        public init(total: Int64, content: Int64) {
            self.total = total
            self.content = content
        }
    }
}

extension Docker.Engine.ImageManifestSummary {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case image
        case attestation
        case unknown
        case other(String)
    }
}

extension Docker.Engine.ImageManifestSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageData: Hashable, Sendable, JSON.Coded {
        @Named("Containers")
        public var containers: [String]
        @Named("Size")
        public var size: Docker.Engine.ImageManifestSummary.ImageData.Size
        @Named("Platform")
        public var platform: Docker.Engine.OCIPlatform?
        @Named("Identity")
        public var identity: Docker.Engine.Identity?

        public init(containers: [String], size: Docker.Engine.ImageManifestSummary.ImageData.Size, platform: Docker.Engine.OCIPlatform? = nil, identity: Docker.Engine.Identity? = nil) {
            self.containers = containers
            self.size = size
            self.platform = platform
            self.identity = identity
        }
    }
}

extension Docker.Engine.ImageManifestSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttestationData: Hashable, Sendable, JSON.Coded {
        @Named("For")
        public var `for`: String

        public init(for: String) {
            self.`for` = `for`
        }
    }
}
