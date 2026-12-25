extension Docker.Engine.Path {
    public struct Swarm: Sendable {
        let contract: Docker.Engine.API
        public var initial: Docker.Engine.Path.Swarm.Init { .init(contract: contract) }
        public var join: Docker.Engine.Path.Swarm.Join { .init(contract: contract) }
        public var leave: Docker.Engine.Path.Swarm.Leave { .init(contract: contract) }
        public var update: Docker.Engine.Path.Swarm.Update { .init(contract: contract) }
        public var unlockkey: Docker.Engine.Path.Swarm.Unlockkey { .init(contract: contract) }
        public var unlock: Docker.Engine.Path.Swarm.Unlock { .init(contract: contract) }
        public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Swarm { try await self.contract.swarm.get() }

        public struct Init: Sendable {
            let contract: Docker.Engine.API
            public func create(
                listenAddr: String? = nil,
                advertiseAddr: String? = nil,
                dataPathAddr: String? = nil,
                dataPathPort: Int64? = nil,
                defaultAddrPool: [String]? = nil,
                forceNewCluster: Bool? = nil,
                subnetSize: Int64? = nil,
                spec: Docker.Engine.SwarmSpec? = nil
            ) async throws(Docker.Engine.Failure) -> String {
                try await self.contract.swarm.initial.create(
                    Docker.Engine.API.Swarm.Init.Request.Create(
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

        public struct Join: Sendable {
            let contract: Docker.Engine.API
            public func create(listenAddr: String, remoteAddrs: [String], joinToken: String, advertiseAddr: String? = nil, dataPathAddr: String? = nil) async throws(Docker.Engine.Failure) {
                try await self.contract.swarm.join.create(
                    Docker.Engine.API.Swarm.Join.Request.Create(listenAddr: listenAddr, remoteAddrs: remoteAddrs, joinToken: joinToken, advertiseAddr: advertiseAddr, dataPathAddr: dataPathAddr)
                )
            }
        }

        public struct Leave: Sendable {
            let contract: Docker.Engine.API
            public func create(force: Bool? = nil) async throws(Docker.Engine.Failure) { try await self.contract.swarm.leave.create(Docker.Engine.API.Swarm.Leave.Request.CreateQuery(force: force)) }
        }

        public struct Update: Sendable {
            let contract: Docker.Engine.API
            public func create(_ query: Docker.Engine.API.Swarm.Update.Request.CreateQuery, _ request: Docker.Engine.API.Swarm.Update.Request.Create) async throws(Docker.Engine.Failure) {
                try await self.contract.swarm.update.create(query, request)
            }
        }

        public struct Unlockkey: Sendable {
            let contract: Docker.Engine.API
            public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.API.Swarm.Unlockkey.Reply.Get { try await self.contract.swarm.unlockkey.get() }
        }

        public struct Unlock: Sendable {
            let contract: Docker.Engine.API
            public func create(unlockKey: String? = nil) async throws(Docker.Engine.Failure) {
                try await self.contract.swarm.unlock.create(Docker.Engine.API.Swarm.Unlock.Request.Create(unlockKey: unlockKey))
            }
        }
    }
}
