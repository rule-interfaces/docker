import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TLSInfo: Hashable, Sendable, JSON.Coded {
        @Named("TrustRoot")
        public var trustRoot: String?
        @Named("CertIssuerSubject")
        public var certIssuerSubject: String?
        @Named("CertIssuerPublicKey")
        public var certIssuerPublicKey: String?

        public init(trustRoot: String? = nil, certIssuerSubject: String? = nil, certIssuerPublicKey: String? = nil) {
            self.trustRoot = trustRoot
            self.certIssuerSubject = certIssuerSubject
            self.certIssuerPublicKey = certIssuerPublicKey
        }
    }
}
