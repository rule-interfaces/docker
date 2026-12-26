import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DriverData: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Data")
        public var data: [String: String]

        public init(name: String, data: [String: String]) {
            self.name = name
            self.data = data
        }
    }
}
