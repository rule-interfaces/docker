public import Byte

extension Docker.Engine.Path {
    public struct Images: Sendable {
        let contract: Docker.Engine.API
        public var json: Docker.Engine.Path.Images.Json { .init(contract: contract) }
        public var create: Docker.Engine.Path.Images.Create { .init(contract: contract) }
        public var search: Docker.Engine.Path.Images.Search { .init(contract: contract) }
        public var prune: Docker.Engine.Path.Images.Prune { .init(contract: contract) }
        public var get: Docker.Engine.Path.Images.Get { .init(contract: contract) }
        public var load: Docker.Engine.Path.Images.Load { .init(contract: contract) }
        public func callAsFunction(_ name: String) -> Docker.Engine.Path.Images.Item { .init(contract: contract, name: name) }

        public struct Json: Sendable {
            let contract: Docker.Engine.API
            public func list(
                all: Bool? = nil,
                filters: String? = nil,
                sharedSize: Bool? = nil,
                digests: Bool? = nil,
                manifests: Bool? = nil,
                identity: Bool? = nil
            ) async throws(Docker.Engine.Failure) -> [Docker.Engine.ImageSummary] {
                try await self.contract.images.json.list(
                    Docker.Engine.API.Images.Json.Request.ListQuery(all: all, filters: filters, sharedSize: sharedSize, digests: digests, manifests: manifests, identity: identity)
                )
            }
        }

        public struct Create: Sendable {
            let contract: Docker.Engine.API
            public func create(
                _ query: Docker.Engine.API.Images.Create.Request.CreateQuery,
                _ headers: Docker.Engine.API.Images.Create.Request.CreateHeaders,
                _ request: String
            ) async throws(Docker.Engine.Failure) { try await self.contract.images.create.create(query, headers, request) }
        }

        public struct Search: Sendable {
            let contract: Docker.Engine.API
            public func list(term: String, limit: Int64? = nil, filters: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.API.Images.Search.Reply.List] {
                try await self.contract.images.search.list(Docker.Engine.API.Images.Search.Request.ListQuery(term: term, limit: limit, filters: filters))
            }
        }

        public struct Prune: Sendable {
            let contract: Docker.Engine.API
            public func create(filters: String? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.API.Images.Prune.Reply.Create {
                try await self.contract.images.prune.create(Docker.Engine.API.Images.Prune.Request.CreateQuery(filters: filters))
            }
        }

        public struct Get: Sendable {
            let contract: Docker.Engine.API
            public func get(names: [String]? = nil, platform: [String]? = nil) async throws(Docker.Engine.Failure) -> [Byte] {
                try await self.contract.images.get.get(Docker.Engine.API.Images.Get.Request.GetQueryQuery(names: names, platform: platform))
            }
        }

        public struct Load: Sendable {
            let contract: Docker.Engine.API
            public func create(_ query: Docker.Engine.API.Images.Load.Request.CreateQuery, _ request: [Byte]) async throws(Docker.Engine.Failure) {
                try await self.contract.images.load.create(query, request)
            }
        }

        public struct Item: Sendable {
            let contract: Docker.Engine.API
            let name: String
            public var json: Docker.Engine.Path.Images.Item.Json { .init(contract: contract, name: name) }
            public var attestations: Docker.Engine.Path.Images.Item.Attestations { .init(contract: contract, name: name) }
            public var history: Docker.Engine.Path.Images.Item.History { .init(contract: contract, name: name) }
            public var get: Docker.Engine.Path.Images.Item.Get { .init(contract: contract, name: name) }
            public func push(_ query: Docker.Engine.API.Images.Request.PushQuery, _ headers: Docker.Engine.API.Images.Request.PushHeaders) async throws(Docker.Engine.Failure) {
                try await self.contract.images.push(name: self.name, query, headers)
            }
            public func tag(repo: String? = nil, tag: String? = nil) async throws(Docker.Engine.Failure) {
                try await self.contract.images.tag(name: self.name, Docker.Engine.API.Images.Request.TagQuery(repo: repo, tag: tag))
            }
            public func delete(force: Bool? = nil, noprune: Bool? = nil, platforms: [String]? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.ImageDeleteResponseItem] {
                try await self.contract.images.delete(name: self.name, Docker.Engine.API.Images.Request.DeleteQuery(force: force, noprune: noprune, platforms: platforms))
            }

            public struct Json: Sendable {
                let contract: Docker.Engine.API
                let name: String
                public func get(manifests: Bool? = nil, platform: String? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.ImageInspect {
                    try await self.contract.images.json.get(name: self.name, Docker.Engine.API.Images.Json.Request.GetQuery(manifests: manifests, platform: platform))
                }
            }

            public struct Attestations: Sendable {
                let contract: Docker.Engine.API
                let name: String
                public func list(platform: [String]? = nil, type: [String]? = nil, statement: Bool? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.AttestationStatement] {
                    try await self.contract.images.attestations.list(name: self.name, Docker.Engine.API.Images.Attestations.Request.ListQuery(platform: platform, type: type, statement: statement))
                }
            }

            public struct History: Sendable {
                let contract: Docker.Engine.API
                let name: String
                public func list(platform: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.ImageHistoryResponseItem] {
                    try await self.contract.images.history.list(name: self.name, Docker.Engine.API.Images.History.Request.ListQuery(platform: platform))
                }
            }

            public struct Get: Sendable {
                let contract: Docker.Engine.API
                let name: String
                public func get(platform: [String]? = nil) async throws(Docker.Engine.Failure) -> [Byte] {
                    try await self.contract.images.get.get(name: self.name, Docker.Engine.API.Images.Get.Request.GetNameQuery(platform: platform))
                }
            }
        }
    }
}
