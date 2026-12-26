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
        public var buildSignerUri: String?
        @Named("BuildSignerDigest")
        public var buildSignerDigest: String?
        @Named("RunnerEnvironment")
        public var runnerEnvironment: String?
        @Named("SourceRepositoryURI")
        public var sourceRepositoryUri: String?
        @Named("SourceRepositoryDigest")
        public var sourceRepositoryDigest: String?
        @Named("SourceRepositoryRef")
        public var sourceRepositoryRef: String?
        @Named("SourceRepositoryIdentifier")
        public var sourceRepositoryIdentifier: String?
        @Named("SourceRepositoryOwnerURI")
        public var sourceRepositoryOwnerUri: String?
        @Named("SourceRepositoryOwnerIdentifier")
        public var sourceRepositoryOwnerIdentifier: String?
        @Named("BuildConfigURI")
        public var buildConfigUri: String?
        @Named("BuildConfigDigest")
        public var buildConfigDigest: String?
        @Named("BuildTrigger")
        public var buildTrigger: String?
        @Named("RunInvocationURI")
        public var runInvocationUri: String?
        @Named("SourceRepositoryVisibilityAtSigning")
        public var sourceRepositoryVisibilityAtSigning: String?

        public init(
            certificateIssuer: String? = nil,
            subjectAlternativeName: String? = nil,
            issuer: String? = nil,
            buildSignerUri: String? = nil,
            buildSignerDigest: String? = nil,
            runnerEnvironment: String? = nil,
            sourceRepositoryUri: String? = nil,
            sourceRepositoryDigest: String? = nil,
            sourceRepositoryRef: String? = nil,
            sourceRepositoryIdentifier: String? = nil,
            sourceRepositoryOwnerUri: String? = nil,
            sourceRepositoryOwnerIdentifier: String? = nil,
            buildConfigUri: String? = nil,
            buildConfigDigest: String? = nil,
            buildTrigger: String? = nil,
            runInvocationUri: String? = nil,
            sourceRepositoryVisibilityAtSigning: String? = nil
        ) {
            self.certificateIssuer = certificateIssuer
            self.subjectAlternativeName = subjectAlternativeName
            self.issuer = issuer
            self.buildSignerUri = buildSignerUri
            self.buildSignerDigest = buildSignerDigest
            self.runnerEnvironment = runnerEnvironment
            self.sourceRepositoryUri = sourceRepositoryUri
            self.sourceRepositoryDigest = sourceRepositoryDigest
            self.sourceRepositoryRef = sourceRepositoryRef
            self.sourceRepositoryIdentifier = sourceRepositoryIdentifier
            self.sourceRepositoryOwnerUri = sourceRepositoryOwnerUri
            self.sourceRepositoryOwnerIdentifier = sourceRepositoryOwnerIdentifier
            self.buildConfigUri = buildConfigUri
            self.buildConfigDigest = buildConfigDigest
            self.buildTrigger = buildTrigger
            self.runInvocationUri = runInvocationUri
            self.sourceRepositoryVisibilityAtSigning = sourceRepositoryVisibilityAtSigning
        }
    }
}
