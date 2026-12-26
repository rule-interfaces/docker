import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerdInfo: Hashable, Sendable, JSON.Coded {
        @Named("Address")
        public var address: String?
        @Named("Namespaces")
        public var namespaces: Docker.Engine.ContainerdInfo.Namespaces?

        public init(address: String? = nil, namespaces: Docker.Engine.ContainerdInfo.Namespaces? = nil) {
            self.address = address
            self.namespaces = namespaces
        }
    }
}

extension Docker.Engine.ContainerdInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Namespaces: Hashable, Sendable, JSON.Coded {
        @Named("Containers")
        public var containers: String?
        @Named("Plugins")
        public var plugins: String?

        public init(containers: String? = nil, plugins: String? = nil) {
            self.containers = containers
            self.plugins = plugins
        }
    }
}
