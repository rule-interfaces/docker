public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerThrottlingData: Hashable, Sendable, JSON.Coded {
        public var periods: Int64?
        public var throttledPeriods: Int64?
        public var throttledTime: Int64?

        public init(periods: Int64? = nil, throttledPeriods: Int64? = nil, throttledTime: Int64? = nil) {
            self.periods = periods
            self.throttledPeriods = throttledPeriods
            self.throttledTime = throttledTime
        }
    }
}
