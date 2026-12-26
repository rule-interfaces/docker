import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Topology: Hashable, Sendable, JSON.Coded {
        @Named("Segments")
        public var segments: [String: String]?

        public init(segments: [String: String]? = nil) {
            self.segments = segments
        }
    }
}
