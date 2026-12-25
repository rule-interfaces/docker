public import Byte

extension Docker.Engine.Path {
    public struct Tasks: Sendable {
        let contract: Docker.Engine.API
        public func callAsFunction(_ id: String) -> Docker.Engine.Path.Tasks.Item { .init(contract: contract, id: id) }
        public func list(filters: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.Task] {
            try await self.contract.tasks.list(Docker.Engine.API.Tasks.Request.ListQuery(filters: filters))
        }

        public struct Item: Sendable {
            let contract: Docker.Engine.API
            let id: String
            public var logs: Docker.Engine.Path.Tasks.Item.Logs { .init(contract: contract, id: id) }
            public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Task { try await self.contract.tasks.get(id: self.id) }

            public struct Logs: Sendable {
                let contract: Docker.Engine.API
                let id: String
                public func get(
                    details: Bool? = nil,
                    follow: Bool? = nil,
                    stdout: Bool? = nil,
                    stderr: Bool? = nil,
                    since: Int64? = nil,
                    timestamps: Bool? = nil,
                    tail: String? = nil
                ) async throws(Docker.Engine.Failure) -> [Byte] {
                    try await self.contract.tasks.logs.get(
                        id: self.id,
                        Docker.Engine.API.Tasks.Logs.Request.GetQuery(details: details, follow: follow, stdout: stdout, stderr: stderr, since: since, timestamps: timestamps, tail: tail)
                    )
                }
            }
        }
    }
}
