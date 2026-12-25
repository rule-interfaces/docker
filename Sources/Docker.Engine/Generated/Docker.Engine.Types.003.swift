import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthConfig: Hashable, Sendable, JSON.Coded {
        @Named("Test")
        public var test: [String]?
        @Named("Interval")
        public var interval: Int64?
        @Named("Timeout")
        public var timeout: Int64?
        @Named("Retries")
        public var retries: Int64?
        @Named("StartPeriod")
        public var startPeriod: Int64?
        @Named("StartInterval")
        public var startInterval: Int64?

        public init(test: [String]? = nil, interval: Int64? = nil, timeout: Int64? = nil, retries: Int64? = nil, startPeriod: Int64? = nil, startInterval: Int64? = nil) {
            self.test = test
            self.interval = interval
            self.timeout = timeout
            self.retries = retries
            self.startPeriod = startPeriod
            self.startInterval = startInterval
        }
    }
}
