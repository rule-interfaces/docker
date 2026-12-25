public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Docker.Engine.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Distribution: Distribution.Interface, Sendable {
        public protocol Interface {
            var json: Docker.Engine.API.Distribution.Json { get }
        }
    }
}

extension Docker.Engine.API.Distribution: HTTP.Interface {}
