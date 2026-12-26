import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MountPoint: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: String?
        @Named("Name")
        public var name: String?
        @Named("Source")
        public var source: String?
        @Named("Destination")
        public var destination: String?
        @Named("Driver")
        public var driver: String?
        @Named("Mode")
        public var mode: String?
        @Named("RW")
        public var rw: Bool?
        @Named("Propagation")
        public var propagation: String?

        public init(
            type: String? = nil,
            name: String? = nil,
            source: String? = nil,
            destination: String? = nil,
            driver: String? = nil,
            mode: String? = nil,
            rw: Bool? = nil,
            propagation: String? = nil
        ) {
            self.type = type
            self.name = name
            self.source = source
            self.destination = destination
            self.driver = driver
            self.mode = mode
            self.rw = rw
            self.propagation = propagation
        }
    }
}
