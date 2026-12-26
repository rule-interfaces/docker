import Coder_Macros
public import Docker_Engine_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DockerEngineContracts.API.Networks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DockerEngineContracts.API.Networks.Create.Request.Create) async throws(Docker.Engine.Failure) -> Docker.Engine.NetworkCreateResponse
        }
    }
}

extension DockerEngineContracts.API.Networks.Create: HTTP.Interface {}

extension DockerEngineContracts.API.Networks.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/networks/create"
        HTTP.Body.json(DockerEngineContracts.API.Networks.Create.Request.Create.self)
    }
}

extension DockerEngineContracts.API.Networks.Create {
    public enum Request {}
}

extension DockerEngineContracts.API.Networks.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Driver")
        public var driver: String?
        @Named("Scope")
        public var scope: String?
        @Named("Internal")
        public var `internal`: Bool?
        @Named("Attachable")
        public var attachable: Bool?
        @Named("Ingress")
        public var ingress: Bool?
        @Named("ConfigOnly")
        public var configOnly: Bool?
        @Named("ConfigFrom")
        public var configFrom: Docker.Engine.ConfigReference?
        @Named("IPAM")
        public var ipam: Docker.Engine.IPAM?
        @Named("EnableIPv4")
        public var enableIpv4: Bool?
        @Named("EnableIPv6")
        public var enableIpv6: Bool?
        @Named("Options")
        public var options: [String: String]?
        @Named("Labels")
        public var labels: [String: String]?

        public init(
            name: String,
            driver: String? = nil,
            scope: String? = nil,
            internal: Bool? = nil,
            attachable: Bool? = nil,
            ingress: Bool? = nil,
            configOnly: Bool? = nil,
            configFrom: Docker.Engine.ConfigReference? = nil,
            ipam: Docker.Engine.IPAM? = nil,
            enableIpv4: Bool? = nil,
            enableIpv6: Bool? = nil,
            options: [String: String]? = nil,
            labels: [String: String]? = nil
        ) {
            self.name = name
            self.driver = driver
            self.scope = scope
            self.`internal` = `internal`
            self.attachable = attachable
            self.ingress = ingress
            self.configOnly = configOnly
            self.configFrom = configFrom
            self.ipam = ipam
            self.enableIpv4 = enableIpv4
            self.enableIpv6 = enableIpv6
            self.options = options
            self.labels = labels
        }
    }
}
