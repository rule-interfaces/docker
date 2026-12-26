public import Docker_Engine_Types

extension Docker.Engine.Path.Containers.Item {
    public struct Attach: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Containers.Item {
    public var attach: Docker.Engine.Path.Containers.Item.Attach { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Containers.Item.Attach {
    public func callAsFunction(detachKeys: String? = nil, logs: Bool? = nil, stream: Bool? = nil, stdin: Bool? = nil, stdout: Bool? = nil, stderr: Bool? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.containers.attach(
            id: self.id,
            DockerEngineContracts.API.Containers.Attach.RequestValues.CallAsFunctionQuery(detachKeys: detachKeys, logs: logs, stream: stream, stdin: stdin, stdout: stdout, stderr: stderr)
        )
    }
}
