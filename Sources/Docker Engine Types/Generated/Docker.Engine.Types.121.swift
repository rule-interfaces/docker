import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexInfo: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Mirrors")
        public var mirrors: [String]?
        @Named("Secure")
        public var secure: Bool?
        @Named("Official")
        public var official: Bool?

        public init(name: String? = nil, mirrors: [String]? = nil, secure: Bool? = nil, official: Bool? = nil) {
            self.name = name
            self.mirrors = mirrors
            self.secure = secure
            self.official = official
        }
    }
}
