public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthcheckResult: Hashable, Sendable, JSON.Coded {
        @Named("Start")
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("End")
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ExitCode")
        public var exitCode: Int64?
        @Named("Output")
        public var output: String?

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, exitCode: Int64? = nil, output: String? = nil) {
            self.start = start
            self.end = end
            self.exitCode = exitCode
            self.output = output
        }
    }
}
