import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceObject: Hashable, Sendable, JSON.Coded {
        @Named("NanoCPUs")
        public var nanoCPUs: Int64?
        @Named("MemoryBytes")
        public var memoryBytes: Int64?
        @Named("GenericResources")
        public var genericResources: [Docker.Engine.ResourceObject.GenericResources]?

        public init(nanoCPUs: Int64? = nil, memoryBytes: Int64? = nil, genericResources: [Docker.Engine.ResourceObject.GenericResources]? = nil) {
            self.nanoCPUs = nanoCPUs
            self.memoryBytes = memoryBytes
            self.genericResources = genericResources
        }
    }
}

extension Docker.Engine.ResourceObject.GenericResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamedResourceSpec: Hashable, Sendable, JSON.Coded {
        @Named("Kind")
        public var kind: String?
        @Named("Value")
        public var value: String?

        public init(kind: String? = nil, value: String? = nil) {
            self.kind = kind
            self.value = value
        }
    }
}

extension Docker.Engine.ResourceObject.GenericResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscreteResourceSpec: Hashable, Sendable, JSON.Coded {
        @Named("Kind")
        public var kind: String?
        @Named("Value")
        public var value: Int64?

        public init(kind: String? = nil, value: Int64? = nil) {
            self.kind = kind
            self.value = value
        }
    }
}

extension Docker.Engine.ResourceObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenericResources: Hashable, Sendable, JSON.Coded {
        @Named("NamedResourceSpec")
        public var namedResourceSpec: Docker.Engine.ResourceObject.GenericResources.NamedResourceSpec?
        @Named("DiscreteResourceSpec")
        public var discreteResourceSpec: Docker.Engine.ResourceObject.GenericResources.DiscreteResourceSpec?

        public init(
            namedResourceSpec: Docker.Engine.ResourceObject.GenericResources.NamedResourceSpec? = nil,
            discreteResourceSpec: Docker.Engine.ResourceObject.GenericResources.DiscreteResourceSpec? = nil
        ) {
            self.namedResourceSpec = namedResourceSpec
            self.discreteResourceSpec = discreteResourceSpec
        }
    }
}
