public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DockerEngineContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct System: System.Interface, Sendable {
        public protocol Interface {
            var df: DockerEngineContracts.API.System.Df { get }
        }
    }
}

extension DockerEngineContracts.API.System: HTTP.Interface {}
