import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthcheckResult: Hashable, Sendable, JSON.Coded {
        @Named("Start")
        public var start: String?
        @Named("End")
        public var end: String?
        @Named("ExitCode")
        public var exitCode: Int64?
        @Named("Output")
        public var output: String?

        public init(start: String? = nil, end: String? = nil, exitCode: Int64? = nil, output: String? = nil) {
            self.start = start
            self.end = end
            self.exitCode = exitCode
            self.output = output
        }
    }
}
