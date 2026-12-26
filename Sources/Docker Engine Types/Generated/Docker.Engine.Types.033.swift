import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VolumeListResponse: Hashable, Sendable, JSON.Coded {
        @Named("Volumes")
        public var volumes: [Docker.Engine.Volume]?
        @Named("Warnings")
        public var warnings: [String]?

        public init(volumes: [Docker.Engine.Volume]? = nil, warnings: [String]? = nil) {
            self.volumes = volumes
            self.warnings = warnings
        }
    }
}
