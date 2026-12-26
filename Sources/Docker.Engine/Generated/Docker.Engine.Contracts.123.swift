public import Docker_Engine_Types

extension Docker.Engine.Path.Swarm {
    public struct Init: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Swarm {
    public var `init`: Docker.Engine.Path.Swarm.Init { .init(contract: contract) }
}

extension Docker.Engine.Path.Swarm.Init {
    public func create(
        listenAddr: String? = nil,
        advertiseAddr: String? = nil,
        dataPathAddr: String? = nil,
        dataPathPort: UInt32? = nil,
        defaultAddrPool: [String]? = nil,
        forceNewCluster: Bool? = nil,
        subnetSize: UInt32? = nil,
        spec: Docker.Engine.SwarmSpec? = nil
    ) async throws(Docker.Engine.Failure) -> String {
        try await self.contract.swarm.`init`.create(
            DockerEngineContracts.API.Swarm.Init.Request.Create(
                listenAddr: listenAddr,
                advertiseAddr: advertiseAddr,
                dataPathAddr: dataPathAddr,
                dataPathPort: dataPathPort,
                defaultAddrPool: defaultAddrPool,
                forceNewCluster: forceNewCluster,
                subnetSize: subnetSize,
                spec: spec
            )
        )
    }
}
