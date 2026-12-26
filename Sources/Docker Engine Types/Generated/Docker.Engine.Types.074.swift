import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identity: Hashable, Sendable, JSON.Coded {
        @Named("Signature")
        public var signature: [Docker.Engine.SignatureIdentity]?
        @Named("Pull")
        public var pull: [Docker.Engine.PullIdentity]?
        @Named("Build")
        public var build: [Docker.Engine.BuildIdentity]?

        public init(signature: [Docker.Engine.SignatureIdentity]? = nil, pull: [Docker.Engine.PullIdentity]? = nil, build: [Docker.Engine.BuildIdentity]? = nil) {
            self.signature = signature
            self.pull = pull
            self.build = build
        }
    }
}
