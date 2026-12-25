extension Docker.Engine.Path {
    public struct Volumes: Sendable {
        let contract: Docker.Engine.API
        public var create: Docker.Engine.Path.Volumes.Create { .init(contract: contract) }
        public var prune: Docker.Engine.Path.Volumes.Prune { .init(contract: contract) }
        public func callAsFunction(_ name: String) -> Docker.Engine.Path.Volumes.Item { .init(contract: contract, name: name) }
        public func get(filters: String? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.VolumeListResponse {
            try await self.contract.volumes.get(Docker.Engine.API.Volumes.Request.GetQueryQuery(filters: filters))
        }

        public struct Create: Sendable {
            let contract: Docker.Engine.API
            public func create(
                name: String? = nil,
                driver: String? = nil,
                driverOpts: [String: String]? = nil,
                labels: [String: String]? = nil,
                clusterVolumeSpec: Docker.Engine.ClusterVolumeSpec? = nil
            ) async throws(Docker.Engine.Failure) -> Docker.Engine.Volume {
                try await self.contract.volumes.create.create(
                    Docker.Engine.API.Volumes.Create.Request.Create(name: name, driver: driver, driverOpts: driverOpts, labels: labels, clusterVolumeSpec: clusterVolumeSpec)
                )
            }
        }

        public struct Prune: Sendable {
            let contract: Docker.Engine.API
            public func create(filters: String? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.API.Volumes.Prune.Reply.Create {
                try await self.contract.volumes.prune.create(Docker.Engine.API.Volumes.Prune.Request.CreateQuery(filters: filters))
            }
        }

        public struct Item: Sendable {
            let contract: Docker.Engine.API
            let name: String
            public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Volume { try await self.contract.volumes.get(name: self.name) }
            public func replace(_ query: Docker.Engine.API.Volumes.Request.ReplaceQuery, _ request: Docker.Engine.API.Volumes.Request.Replace) async throws(Docker.Engine.Failure) {
                try await self.contract.volumes.replace(name: self.name, query, request)
            }
            public func delete(force: Bool? = nil) async throws(Docker.Engine.Failure) {
                try await self.contract.volumes.delete(name: self.name, Docker.Engine.API.Volumes.Request.DeleteQuery(force: force))
            }
        }
    }
}
