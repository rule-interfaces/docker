public import Byte

extension Docker.Engine.Path {
    public struct Build: Sendable {
        let contract: Docker.Engine.API
        public var prune: Docker.Engine.Path.Build.Prune { .init(contract: contract) }
        public func create(_ query: Docker.Engine.API.Build.Request.CreateQuery, _ headers: Docker.Engine.API.Build.Request.CreateHeaders, _ request: [Byte]) async throws(Docker.Engine.Failure) {
            try await self.contract.build.create(query, headers, request)
        }

        public struct Prune: Sendable {
            let contract: Docker.Engine.API
            public func create(
                reservedSpace: Int64? = nil,
                maxUsedSpace: Int64? = nil,
                minFreeSpace: Int64? = nil,
                all: Bool? = nil,
                filters: String? = nil
            ) async throws(Docker.Engine.Failure) -> Docker.Engine.API.Build.Prune.Reply.Create {
                try await self.contract.build.prune.create(
                    Docker.Engine.API.Build.Prune.Request.CreateQuery(reservedSpace: reservedSpace, maxUsedSpace: maxUsedSpace, minFreeSpace: minFreeSpace, all: all, filters: filters)
                )
            }
        }
    }
}
