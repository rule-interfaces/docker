public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Docker.Engine.API.Containers {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Changes: Changes.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(Docker.Engine.Failure) -> [Docker.Engine.FilesystemChange]
        }
    }
}

extension Docker.Engine.API.Containers.Changes: HTTP.Interface {}

extension Docker.Engine.API.Containers.Changes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/containers"
        \.id
        "changes"
    }
}
