import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThrottleDevice: Hashable, Sendable, JSON.Coded {
        @Named("Path")
        public var path: String?
        @Named("Rate")
        public var rate: Int64?

        public init(path: String? = nil, rate: Int64? = nil) {
            self.path = path
            self.rate = rate
        }
    }
}
