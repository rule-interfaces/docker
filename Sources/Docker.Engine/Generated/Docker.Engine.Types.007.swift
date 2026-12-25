import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerTopResponse: Hashable, Sendable, JSON.Coded {
        @Named("Titles")
        public var titles: [String]?
        @Named("Processes")
        public var processes: [[String]]?

        public init(titles: [String]? = nil, processes: [[String]]? = nil) {
            self.titles = titles
            self.processes = processes
        }
    }
}
