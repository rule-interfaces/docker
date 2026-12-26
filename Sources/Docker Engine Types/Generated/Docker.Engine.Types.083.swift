import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NRIInfo: Hashable, Sendable, JSON.Coded {
        @Named("Info")
        public var info: [[String]]?

        public init(info: [[String]]? = nil) {
            self.info = info
        }
    }
}
