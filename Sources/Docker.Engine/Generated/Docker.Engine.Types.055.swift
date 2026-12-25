import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributionInspect: Hashable, Sendable, JSON.Coded {
        @Named("Descriptor")
        public var descriptor: Docker.Engine.OCIDescriptor
        @Named("Platforms")
        public var platforms: [Docker.Engine.OCIPlatform?]

        public init(descriptor: Docker.Engine.OCIDescriptor, platforms: [Docker.Engine.OCIPlatform?]) {
            self.descriptor = descriptor
            self.platforms = platforms
        }
    }
}
