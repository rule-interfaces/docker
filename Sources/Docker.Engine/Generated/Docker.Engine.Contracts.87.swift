extension Docker.Engine.Path {
    public struct Distribution: Sendable {
        let contract: Docker.Engine.API
        public func callAsFunction(_ name: String) -> Docker.Engine.Path.Distribution.Item { .init(contract: contract, name: name) }

        public struct Item: Sendable {
            let contract: Docker.Engine.API
            let name: String
            public var json: Docker.Engine.Path.Distribution.Item.Json { .init(contract: contract, name: name) }

            public struct Json: Sendable {
                let contract: Docker.Engine.API
                let name: String
                public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.DistributionInspect { try await self.contract.distribution.json.get(name: self.name) }
            }
        }
    }
}
