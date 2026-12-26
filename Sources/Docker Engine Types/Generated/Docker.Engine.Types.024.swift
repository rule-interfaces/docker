import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemVersion: Hashable, Sendable, JSON.Coded {
        @Named("Platform")
        public var platform: Docker.Engine.SystemVersion.Platform?
        @Named("Components")
        public var components: [Docker.Engine.SystemVersion.Components]?
        @Named("Version")
        public var version: String?
        @Named("ApiVersion")
        public var apiVersion: String?
        @Named("MinAPIVersion")
        public var minApiVersion: String?
        @Named("GitCommit")
        public var gitCommit: String?
        @Named("GoVersion")
        public var goVersion: String?
        @Named("Os")
        public var os: String?
        @Named("Arch")
        public var arch: String?
        @Named("KernelVersion")
        public var kernelVersion: String?
        @Named("Experimental")
        public var experimental: Bool?
        @Named("BuildTime")
        public var buildTime: String?

        public init(
            platform: Docker.Engine.SystemVersion.Platform? = nil,
            components: [Docker.Engine.SystemVersion.Components]? = nil,
            version: String? = nil,
            apiVersion: String? = nil,
            minApiVersion: String? = nil,
            gitCommit: String? = nil,
            goVersion: String? = nil,
            os: String? = nil,
            arch: String? = nil,
            kernelVersion: String? = nil,
            experimental: Bool? = nil,
            buildTime: String? = nil
        ) {
            self.platform = platform
            self.components = components
            self.version = version
            self.apiVersion = apiVersion
            self.minApiVersion = minApiVersion
            self.gitCommit = gitCommit
            self.goVersion = goVersion
            self.os = os
            self.arch = arch
            self.kernelVersion = kernelVersion
            self.experimental = experimental
            self.buildTime = buildTime
        }
    }
}

extension Docker.Engine.SystemVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Platform: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Docker.Engine.SystemVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Components: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Version")
        public var version: String
        @Named("Details")
        public var details: JSON?

        public init(name: String, version: String, details: JSON? = nil) {
            self.name = name
            self.version = version
            self.details = details
        }
    }
}
