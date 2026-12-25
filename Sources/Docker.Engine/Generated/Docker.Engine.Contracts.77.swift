extension Docker.Engine.Path {
    public struct Exec: Sendable {
        let contract: Docker.Engine.API
        public func callAsFunction(_ id: String) -> Docker.Engine.Path.Exec.Item { .init(contract: contract, id: id) }

        public struct Item: Sendable {
            let contract: Docker.Engine.API
            let id: String
            public var json: Docker.Engine.Path.Exec.Item.Json { .init(contract: contract, id: id) }
            public func start(detach: Bool? = nil, tty: Bool? = nil, consoleSize: [Int64]? = nil) async throws(Docker.Engine.Failure) {
                try await self.contract.exec.start(id: self.id, Docker.Engine.API.Exec.Request.Start(detach: detach, tty: tty, consoleSize: consoleSize))
            }
            public func resize(h: Int64, w: Int64) async throws(Docker.Engine.Failure) { try await self.contract.exec.resize(id: self.id, Docker.Engine.API.Exec.Request.ResizeQuery(h: h, w: w)) }

            public struct Json: Sendable {
                let contract: Docker.Engine.API
                let id: String
                public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.API.Exec.Json.Reply.Get { try await self.contract.exec.json.get(id: self.id) }
            }
        }
    }
}
