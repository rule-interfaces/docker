public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageInspect: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String?
        @Named("Descriptor")
        public var descriptor: Docker.Engine.OCIDescriptor?
        @Named("Manifests")
        public var manifests: [Docker.Engine.ImageManifestSummary]?
        @Named("Identity")
        public var identity: Docker.Engine.Identity?
        @Named("RepoTags")
        public var repoTags: [String]?
        @Named("RepoDigests")
        public var repoDigests: [String]?
        @Named("Comment")
        public var comment: String?
        @Named("Created")
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Author")
        public var author: String?
        @Named("Config")
        public var config: Docker.Engine.ImageConfig?
        @Named("Architecture")
        public var architecture: String?
        @Named("Variant")
        public var variant: String?
        @Named("Os")
        public var os: String?
        @Named("OsVersion")
        public var osVersion: String?
        @Named("Size")
        public var size: Int64?
        @Named("GraphDriver")
        public var graphDriver: Docker.Engine.DriverData?
        @Named("RootFS")
        public var rootFs: Docker.Engine.ImageInspect.RootFS?
        @Named("Metadata")
        public var metadata: Docker.Engine.ImageInspect.Metadata?

        public init(
            id: String? = nil,
            descriptor: Docker.Engine.OCIDescriptor? = nil,
            manifests: [Docker.Engine.ImageManifestSummary]? = nil,
            identity: Docker.Engine.Identity? = nil,
            repoTags: [String]? = nil,
            repoDigests: [String]? = nil,
            comment: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            author: String? = nil,
            config: Docker.Engine.ImageConfig? = nil,
            architecture: String? = nil,
            variant: String? = nil,
            os: String? = nil,
            osVersion: String? = nil,
            size: Int64? = nil,
            graphDriver: Docker.Engine.DriverData? = nil,
            rootFs: Docker.Engine.ImageInspect.RootFS? = nil,
            metadata: Docker.Engine.ImageInspect.Metadata? = nil
        ) {
            self.id = id
            self.descriptor = descriptor
            self.manifests = manifests
            self.identity = identity
            self.repoTags = repoTags
            self.repoDigests = repoDigests
            self.comment = comment
            self.created = created
            self.author = author
            self.config = config
            self.architecture = architecture
            self.variant = variant
            self.os = os
            self.osVersion = osVersion
            self.size = size
            self.graphDriver = graphDriver
            self.rootFs = rootFs
            self.metadata = metadata
        }
    }
}

extension Docker.Engine.ImageInspect {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RootFS: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: String
        @Named("Layers")
        public var layers: [String]?

        public init(type: String, layers: [String]? = nil) {
            self.type = type
            self.layers = layers
        }
    }
}

extension Docker.Engine.ImageInspect {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        @Named("LastTagTime")
        public var lastTagTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(lastTagTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.lastTagTime = lastTagTime
        }
    }
}
