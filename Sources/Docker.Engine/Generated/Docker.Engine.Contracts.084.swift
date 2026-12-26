public import Docker_Engine_Types

extension Docker.Engine.Path.Images {
    public struct Search: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Images {
    public var search: Docker.Engine.Path.Images.Search { .init(contract: contract) }
}

extension Docker.Engine.Path.Images.Search {
    public func list(term: String, limit: Int64? = nil, filters: String? = nil) async throws(Docker.Engine.Failure) -> [DockerEngineContracts.API.Images.Search.Reply.List] {
        try await self.contract.images.search.list(DockerEngineContracts.API.Images.Search.Request.ListQuery(term: term, limit: limit, filters: filters))
    }
}
