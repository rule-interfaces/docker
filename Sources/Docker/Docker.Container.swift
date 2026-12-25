public import Environment
public import IETF_RFC_3986
public import OCI_Distribution
public import OCI_Image
import Product_Macro

extension Docker {
    @Memberwise
    public struct Container: Sendable, Hashable {
        public let name: Swift.String
        public let image: OCI.Distribution.Reference
        public let network: Swift.String
        @Default(nil)
        public let platform: OCI.Image.Platform?
        @Default([:])
        public let environment: [Environment.Name: Swift.String]

        @Default(nil)
        public let port: IETF.RFC.`3986`.URI.Port?

    }
}
