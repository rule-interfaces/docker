public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerThrottlingData: Hashable, Sendable, JSON.Coded {
        public var periods: UInt64?
        public var throttledPeriods: UInt64?
        public var throttledTime: UInt64?

        public init(periods: UInt64? = nil, throttledPeriods: UInt64? = nil, throttledTime: UInt64? = nil) {
            self.periods = periods
            self.throttledPeriods = throttledPeriods
            self.throttledTime = throttledTime
        }
    }
}
