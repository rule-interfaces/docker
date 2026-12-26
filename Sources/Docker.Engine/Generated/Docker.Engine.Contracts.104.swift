public import Docker_Engine_Types

extension Docker.Engine.Path.Exec {
    public struct Item: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Exec {
    public func callAsFunction(_ id: String) -> Docker.Engine.Path.Exec.Item { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Exec.Item {
    public func start(detach: Bool? = nil, tty: Bool? = nil, consoleSize: [Int64]? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.exec.start(id: self.id, DockerEngineContracts.API.Exec.Request.Start(detach: detach, tty: tty, consoleSize: consoleSize))
    }

    public func resize(h: Int64, w: Int64) async throws(Docker.Engine.Failure) { try await self.contract.exec.resize(id: self.id, DockerEngineContracts.API.Exec.Request.ResizeQuery(h: h, w: w)) }
}
