import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceInfo: Hashable, Sendable, JSON.Coded {
        @Named("Source")
        public var source: String?
        @Named("ID")
        public var iD: String?

        public init(source: String? = nil, iD: String? = nil) {
            self.source = source
            self.iD = iD
        }
    }
}
