import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthResponse: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: String
        @Named("IdentityToken")
        public var identityToken: String?

        public init(status: String, identityToken: String? = nil) {
            self.status = status
            self.identityToken = identityToken
        }
    }
}
