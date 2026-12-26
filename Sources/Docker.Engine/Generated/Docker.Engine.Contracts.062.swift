public import Docker_Engine_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DockerEngineContracts.API.Distribution {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Json: Json.Interface, Sendable {
        public protocol Interface {
            func get(name: String) async throws(Docker.Engine.Failure) -> Docker.Engine.DistributionInspect
        }
    }
}

extension DockerEngineContracts.API.Distribution.Json: HTTP.Interface {}

extension DockerEngineContracts.API.Distribution.Json.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/distribution"
        \.name
        "json"
    }
}
