public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Docker.Engine.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct System: System.Interface, Sendable {
        public protocol Interface {
            var df: Docker.Engine.API.System.Df { get }
        }
    }
}

extension Docker.Engine.API.System: HTTP.Interface {}
