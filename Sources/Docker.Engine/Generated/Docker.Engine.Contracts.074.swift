public import Byte
public import Docker_Engine_Types

extension Docker.Engine.Path.Containers.Item {
    public struct Logs: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Containers.Item {
    public var logs: Docker.Engine.Path.Containers.Item.Logs { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Containers.Item.Logs {
    public func get(
        follow: Bool? = nil,
        stdout: Bool? = nil,
        stderr: Bool? = nil,
        since: Int64? = nil,
        until: Int64? = nil,
        timestamps: Bool? = nil,
        tail: String? = nil
    ) async throws(Docker.Engine.Failure) -> [Byte] {
        try await self.contract.containers.logs.get(
            id: self.id,
            DockerEngineContracts.API.Containers.Logs.Request.GetQuery(follow: follow, stdout: stdout, stderr: stderr, since: since, until: until, timestamps: timestamps, tail: tail)
        )
    }
}
