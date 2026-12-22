import Process

extension Docker {
    public struct Failure: Swift.Error, Sendable, Equatable, CustomStringConvertible {
        public let description: Swift.String

        public init(_ description: Swift.String) {
            self.description = description
        }
    }
}

extension Docker.Failure {
    init(_ output: Process.Output) {
        self.init(output.said.isEmpty ? output.exit : "\(output.said)\n\(output.exit)")
    }
}

extension Docker.Failure: Swift.Hashable {}
