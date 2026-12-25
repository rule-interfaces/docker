public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Docker.Engine.API.Distribution {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Json: Json.Interface, Sendable {
        public protocol Interface {
            func get(name: String) async throws(Docker.Engine.Failure) -> Docker.Engine.DistributionInspect
        }
    }
}

extension Docker.Engine.API.Distribution.Json: HTTP.Interface {}

extension Docker.Engine.API.Distribution.Json.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/distribution"
        \.name
        "json"
    }
}
