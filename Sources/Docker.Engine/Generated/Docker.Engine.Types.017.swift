import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageSummary: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String
        @Named("ParentId")
        public var parentId: String
        @Named("RepoTags")
        public var repoTags: [String]
        @Named("RepoDigests")
        public var repoDigests: [String]
        @Named("Created")
        public var created: Int64
        @Named("Size")
        public var size: Int64
        @Named("SharedSize")
        public var sharedSize: Int64
        @Named("Labels")
        public var labels: [String: String]
        @Named("Containers")
        public var containers: Int64
        @Named("Manifests")
        public var manifests: [Docker.Engine.ImageManifestSummary]?
        @Named("Descriptor")
        public var descriptor: Docker.Engine.OCIDescriptor?

        public init(
            id: String,
            parentId: String,
            repoTags: [String],
            repoDigests: [String],
            created: Int64,
            size: Int64,
            sharedSize: Int64,
            labels: [String: String],
            containers: Int64,
            manifests: [Docker.Engine.ImageManifestSummary]? = nil,
            descriptor: Docker.Engine.OCIDescriptor? = nil
        ) {
            self.id = id
            self.parentId = parentId
            self.repoTags = repoTags
            self.repoDigests = repoDigests
            self.created = created
            self.size = size
            self.sharedSize = sharedSize
            self.labels = labels
            self.containers = containers
            self.manifests = manifests
            self.descriptor = descriptor
        }
    }
}
