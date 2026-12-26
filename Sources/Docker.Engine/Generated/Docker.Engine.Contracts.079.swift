public import Docker_Engine_Types

extension Docker.Engine.Path.Containers.Item.Attach {
    public struct Ws: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Containers.Item.Attach {
    public var ws: Docker.Engine.Path.Containers.Item.Attach.Ws { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Containers.Item.Attach.Ws {
    public func get(detachKeys: String? = nil, logs: Bool? = nil, stream: Bool? = nil, stdin: Bool? = nil, stdout: Bool? = nil, stderr: Bool? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.containers.attach.ws.get(
            id: self.id,
            DockerEngineContracts.API.Containers.Attach.Ws.Request.GetQuery(detachKeys: detachKeys, logs: logs, stream: stream, stdin: stdin, stdout: stdout, stderr: stderr)
        )
    }
}
