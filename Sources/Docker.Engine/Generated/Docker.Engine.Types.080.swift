import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallInfo: Hashable, Sendable, JSON.Coded {
        @Named("Driver")
        public var driver: String?
        @Named("Info")
        public var info: [[String]]?

        public init(driver: String? = nil, info: [[String]]? = nil) {
            self.driver = driver
            self.info = info
        }
    }
}
