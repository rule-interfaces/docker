public import Docker_Engine_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DockerEngineContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Version: Version.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Docker.Engine.Failure) -> Docker.Engine.SystemVersion
        }
    }
}

extension DockerEngineContracts.API.Version: HTTP.Interface {}

extension DockerEngineContracts.API.Version.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/version"
    }
}
