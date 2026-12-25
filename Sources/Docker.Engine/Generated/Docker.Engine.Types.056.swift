import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OCIDescriptor: Hashable, Sendable, JSON.Coded {
        @Named("mediaType")
        public var mediaType: String?
        public var digest: String?
        public var size: Int64?
        public var urls: [String]?
        public var annotations: [String: String]?
        public var data: String?
        public var platform: Docker.Engine.OCIPlatform?
        @Named("artifactType")
        public var artifactType: String?

        public init(
            mediaType: String? = nil,
            digest: String? = nil,
            size: Int64? = nil,
            urls: [String]? = nil,
            annotations: [String: String]? = nil,
            data: String? = nil,
            platform: Docker.Engine.OCIPlatform? = nil,
            artifactType: String? = nil
        ) {
            self.mediaType = mediaType
            self.digest = digest
            self.size = size
            self.urls = urls
            self.annotations = annotations
            self.data = data
            self.platform = platform
            self.artifactType = artifactType
        }
    }
}
