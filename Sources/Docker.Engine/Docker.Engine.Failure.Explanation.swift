public import Docker
public import JSON
public import JSON_Macros

extension Docker.Engine.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}
