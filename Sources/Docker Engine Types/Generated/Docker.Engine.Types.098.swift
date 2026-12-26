import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeDescription: Hashable, Sendable, JSON.Coded {
        @Named("Hostname")
        public var hostname: String?
        @Named("Platform")
        public var platform: Docker.Engine.Platform?
        @Named("Resources")
        public var resources: Docker.Engine.ResourceObject?
        @Named("Engine")
        public var engine: Docker.Engine.EngineDescription?
        @Named("TLSInfo")
        public var tlsInfo: Docker.Engine.TLSInfo?

        public init(
            hostname: String? = nil,
            platform: Docker.Engine.Platform? = nil,
            resources: Docker.Engine.ResourceObject? = nil,
            engine: Docker.Engine.EngineDescription? = nil,
            tlsInfo: Docker.Engine.TLSInfo? = nil
        ) {
            self.hostname = hostname
            self.platform = platform
            self.resources = resources
            self.engine = engine
            self.tlsInfo = tlsInfo
        }
    }
}
