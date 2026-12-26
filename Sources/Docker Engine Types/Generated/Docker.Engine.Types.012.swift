import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceRequest: Hashable, Sendable, JSON.Coded {
        @Named("Driver")
        public var driver: String?
        @Named("Count")
        public var count: Int64?
        @Named("DeviceIDs")
        public var deviceIds: [String]?
        @Named("Capabilities")
        public var capabilities: [[String]]?
        @Named("Options")
        public var options: [String: String]?

        public init(driver: String? = nil, count: Int64? = nil, deviceIds: [String]? = nil, capabilities: [[String]]? = nil, options: [String: String]? = nil) {
            self.driver = driver
            self.count = count
            self.deviceIds = deviceIds
            self.capabilities = capabilities
            self.options = options
        }
    }
}
