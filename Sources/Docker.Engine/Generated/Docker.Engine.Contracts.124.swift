public import Docker_Engine_Types

extension Docker.Engine.Path.Swarm {
    public struct Join: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Swarm {
    public var join: Docker.Engine.Path.Swarm.Join { .init(contract: contract) }
}

extension Docker.Engine.Path.Swarm.Join {
    public func create(listenAddr: String, remoteAddrs: [String], joinToken: String, advertiseAddr: String? = nil, dataPathAddr: String? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.swarm.join.create(
            DockerEngineContracts.API.Swarm.Join.Request.Create(listenAddr: listenAddr, remoteAddrs: remoteAddrs, joinToken: joinToken, advertiseAddr: advertiseAddr, dataPathAddr: dataPathAddr)
        )
    }
}
