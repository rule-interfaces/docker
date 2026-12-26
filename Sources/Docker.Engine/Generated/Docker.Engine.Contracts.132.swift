public import Byte
public import Docker_Engine_Types

extension Docker.Engine.Path.Services.Item {
    public struct Logs: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Services.Item {
    public var logs: Docker.Engine.Path.Services.Item.Logs { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Services.Item.Logs {
    public func get(
        details: Bool? = nil,
        follow: Bool? = nil,
        stdout: Bool? = nil,
        stderr: Bool? = nil,
        since: Int64? = nil,
        timestamps: Bool? = nil,
        tail: String? = nil
    ) async throws(Docker.Engine.Failure) -> [Byte] {
        try await self.contract.services.logs.get(
            id: self.id,
            DockerEngineContracts.API.Services.Logs.Request.GetQuery(details: details, follow: follow, stdout: stdout, stderr: stderr, since: since, timestamps: timestamps, tail: tail)
        )
    }
}
