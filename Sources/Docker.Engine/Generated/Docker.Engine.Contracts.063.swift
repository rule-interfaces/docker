public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DockerEngineContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Distribution: Distribution.Interface, Sendable {
        public protocol Interface {
            var json: DockerEngineContracts.API.Distribution.Json { get }
        }
    }
}

extension DockerEngineContracts.API.Distribution: HTTP.Interface {}
