import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignerIdentity: Hashable, Sendable, JSON.Coded {
        @Named("CertificateIssuer")
        public var certificateIssuer: String?
        @Named("SubjectAlternativeName")
        public var subjectAlternativeName: String?
        @Named("Issuer")
        public var issuer: String?
        @Named("BuildSignerURI")
        public var buildSignerURI: String?
        @Named("BuildSignerDigest")
        public var buildSignerDigest: String?
        @Named("RunnerEnvironment")
        public var runnerEnvironment: String?
        @Named("SourceRepositoryURI")
        public var sourceRepositoryURI: String?
        @Named("SourceRepositoryDigest")
        public var sourceRepositoryDigest: String?
        @Named("SourceRepositoryRef")
        public var sourceRepositoryRef: String?
        @Named("SourceRepositoryIdentifier")
        public var sourceRepositoryIdentifier: String?
        @Named("SourceRepositoryOwnerURI")
        public var sourceRepositoryOwnerURI: String?
        @Named("SourceRepositoryOwnerIdentifier")
        public var sourceRepositoryOwnerIdentifier: String?
        @Named("BuildConfigURI")
        public var buildConfigURI: String?
        @Named("BuildConfigDigest")
        public var buildConfigDigest: String?
        @Named("BuildTrigger")
        public var buildTrigger: String?
        @Named("RunInvocationURI")
        public var runInvocationURI: String?
        @Named("SourceRepositoryVisibilityAtSigning")
        public var sourceRepositoryVisibilityAtSigning: String?

        public init(
            certificateIssuer: String? = nil,
            subjectAlternativeName: String? = nil,
            issuer: String? = nil,
            buildSignerURI: String? = nil,
            buildSignerDigest: String? = nil,
            runnerEnvironment: String? = nil,
            sourceRepositoryURI: String? = nil,
            sourceRepositoryDigest: String? = nil,
            sourceRepositoryRef: String? = nil,
            sourceRepositoryIdentifier: String? = nil,
            sourceRepositoryOwnerURI: String? = nil,
            sourceRepositoryOwnerIdentifier: String? = nil,
            buildConfigURI: String? = nil,
            buildConfigDigest: String? = nil,
            buildTrigger: String? = nil,
            runInvocationURI: String? = nil,
            sourceRepositoryVisibilityAtSigning: String? = nil
        ) {
            self.certificateIssuer = certificateIssuer
            self.subjectAlternativeName = subjectAlternativeName
            self.issuer = issuer
            self.buildSignerURI = buildSignerURI
            self.buildSignerDigest = buildSignerDigest
            self.runnerEnvironment = runnerEnvironment
            self.sourceRepositoryURI = sourceRepositoryURI
            self.sourceRepositoryDigest = sourceRepositoryDigest
            self.sourceRepositoryRef = sourceRepositoryRef
            self.sourceRepositoryIdentifier = sourceRepositoryIdentifier
            self.sourceRepositoryOwnerURI = sourceRepositoryOwnerURI
            self.sourceRepositoryOwnerIdentifier = sourceRepositoryOwnerIdentifier
            self.buildConfigURI = buildConfigURI
            self.buildConfigDigest = buildConfigDigest
            self.buildTrigger = buildTrigger
            self.runInvocationURI = runInvocationURI
            self.sourceRepositoryVisibilityAtSigning = sourceRepositoryVisibilityAtSigning
        }
    }
}
