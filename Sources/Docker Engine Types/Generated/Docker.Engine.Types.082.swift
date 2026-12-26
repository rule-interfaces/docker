import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceInfo: Hashable, Sendable, JSON.Coded {
        @Named("Source")
        public var source: String?
        @Named("ID")
        public var id: String?

        public init(source: String? = nil, id: String? = nil) {
            self.source = source
            self.id = id
        }
    }
}
