extension Docker.Engine.Path {
    public struct System: Sendable {
        let contract: Docker.Engine.API
        public var df: Docker.Engine.Path.System.Df { .init(contract: contract) }

        public struct Df: Sendable {
            let contract: Docker.Engine.API
            public func get(type: [Docker.Engine.API.System.Df.Request.GetQuery.TypeValue]? = nil, verbose: Bool? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.API.System.Df.Reply.Get {
                try await self.contract.system.df.get(Docker.Engine.API.System.Df.Request.GetQuery(type: type, verbose: verbose))
            }
        }
    }
}
