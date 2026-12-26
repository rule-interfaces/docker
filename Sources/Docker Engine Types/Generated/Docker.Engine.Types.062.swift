import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerConfig: Hashable, Sendable, JSON.Coded {
        @Named("Hostname")
        public var hostname: String?
        @Named("Domainname")
        public var domainname: String?
        @Named("User")
        public var user: String?
        @Named("AttachStdin")
        public var attachStdin: Bool?
        @Named("AttachStdout")
        public var attachStdout: Bool?
        @Named("AttachStderr")
        public var attachStderr: Bool?
        @Named("ExposedPorts")
        public var exposedPorts: [String: JSON]?
        @Named("Tty")
        public var tty: Bool?
        @Named("OpenStdin")
        public var openStdin: Bool?
        @Named("StdinOnce")
        public var stdinOnce: Bool?
        @Named("Env")
        public var env: [String]?
        @Named("Cmd")
        public var cmd: [String]?
        @Named("Healthcheck")
        public var healthcheck: Docker.Engine.HealthConfig?
        @Named("ArgsEscaped")
        public var argsEscaped: Bool?
        @Named("Image")
        public var image: String?
        @Named("Volumes")
        public var volumes: [String: JSON]?
        @Named("WorkingDir")
        public var workingDir: String?
        @Named("Entrypoint")
        public var entrypoint: [String]?
        @Named("NetworkDisabled")
        public var networkDisabled: Bool?
        @Named("OnBuild")
        public var onBuild: [String]?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("StopSignal")
        public var stopSignal: String?
        @Named("StopTimeout")
        public var stopTimeout: Int64?
        @Named("Shell")
        public var shell: [String]?

        public init(
            hostname: String? = nil,
            domainname: String? = nil,
            user: String? = nil,
            attachStdin: Bool? = nil,
            attachStdout: Bool? = nil,
            attachStderr: Bool? = nil,
            exposedPorts: [String: JSON]? = nil,
            tty: Bool? = nil,
            openStdin: Bool? = nil,
            stdinOnce: Bool? = nil,
            env: [String]? = nil,
            cmd: [String]? = nil,
            healthcheck: Docker.Engine.HealthConfig? = nil,
            argsEscaped: Bool? = nil,
            image: String? = nil,
            volumes: [String: JSON]? = nil,
            workingDir: String? = nil,
            entrypoint: [String]? = nil,
            networkDisabled: Bool? = nil,
            onBuild: [String]? = nil,
            labels: [String: String]? = nil,
            stopSignal: String? = nil,
            stopTimeout: Int64? = nil,
            shell: [String]? = nil
        ) {
            self.hostname = hostname
            self.domainname = domainname
            self.user = user
            self.attachStdin = attachStdin
            self.attachStdout = attachStdout
            self.attachStderr = attachStderr
            self.exposedPorts = exposedPorts
            self.tty = tty
            self.openStdin = openStdin
            self.stdinOnce = stdinOnce
            self.env = env
            self.cmd = cmd
            self.healthcheck = healthcheck
            self.argsEscaped = argsEscaped
            self.image = image
            self.volumes = volumes
            self.workingDir = workingDir
            self.entrypoint = entrypoint
            self.networkDisabled = networkDisabled
            self.onBuild = onBuild
            self.labels = labels
            self.stopSignal = stopSignal
            self.stopTimeout = stopTimeout
            self.shell = shell
        }
    }
}
