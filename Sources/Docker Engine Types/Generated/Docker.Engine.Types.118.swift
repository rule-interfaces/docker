import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignatureIdentity: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Timestamps")
        public var timestamps: [Docker.Engine.SignatureTimestamp]?
        @Named("KnownSigner")
        public var knownSigner: String?
        @Named("DockerReference")
        public var dockerReference: String?
        @Named("Signer")
        public var signer: Docker.Engine.SignerIdentity?
        @Named("SignatureType")
        public var signatureType: Docker.Engine.SignatureIdentity.SignatureType?
        @Named("Error")
        public var error: String?
        @Named("Warnings")
        public var warnings: [String]?

        public init(
            name: String? = nil,
            timestamps: [Docker.Engine.SignatureTimestamp]? = nil,
            knownSigner: String? = nil,
            dockerReference: String? = nil,
            signer: Docker.Engine.SignerIdentity? = nil,
            signatureType: Docker.Engine.SignatureIdentity.SignatureType? = nil,
            error: String? = nil,
            warnings: [String]? = nil
        ) {
            self.name = name
            self.timestamps = timestamps
            self.knownSigner = knownSigner
            self.dockerReference = dockerReference
            self.signer = signer
            self.signatureType = signatureType
            self.error = error
            self.warnings = warnings
        }
    }
}

extension Docker.Engine.SignatureIdentity.SignatureType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bundle-v0.3": .bundleV03
            case "simplesigning-v1": .simplesigningV1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bundleV03: "bundle-v0.3"
        case .simplesigningV1: "simplesigning-v1"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.SignatureIdentity {
    public enum SignatureType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bundleV03
        case simplesigningV1
        case other(String)
    }
}
