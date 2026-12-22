public import Environment
public import IETF_RFC_3986
public import OCI_Distribution
public import OCI_Image

extension Docker {
    public struct Container: Sendable, Equatable {
        public let name: Swift.String
        public let image: OCI.Distribution.Reference
        public let network: Swift.String
        public let platform: OCI.Image.Platform?
        public let environment: [Environment.Name: Swift.String]

        public let port: IETF.RFC.`3986`.URI.Port?

        public init(
            name: Swift.String,
            image: OCI.Distribution.Reference,
            network: Swift.String,
            platform: OCI.Image.Platform? = nil,
            environment: [Environment.Name: Swift.String] = [:],
            port: IETF.RFC.`3986`.URI.Port? = nil
        ) {
            self.name = name
            self.image = image
            self.network = network
            self.platform = platform
            self.environment = environment
            self.port = port
        }
    }
}
