public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Docker.Engine.API.Containers {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Docker.Engine.Failure)
        }
    }
}

extension Docker.Engine.API.Containers.Export: HTTP.Interface {}

extension Docker.Engine.API.Containers.Export.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/containers"
        \.id
        "export"
    }
}
