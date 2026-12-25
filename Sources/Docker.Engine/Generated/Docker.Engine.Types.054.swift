import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var iD: String?
        @Named("Version")
        public var version: Docker.Engine.ObjectVersion?
        @Named("CreatedAt")
        public var createdAt: String?
        @Named("UpdatedAt")
        public var updatedAt: String?
        @Named("Spec")
        public var spec: Docker.Engine.ConfigSpec?

        public init(iD: String? = nil, version: Docker.Engine.ObjectVersion? = nil, createdAt: String? = nil, updatedAt: String? = nil, spec: Docker.Engine.ConfigSpec? = nil) {
            self.iD = iD
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.spec = spec
        }
    }
}
