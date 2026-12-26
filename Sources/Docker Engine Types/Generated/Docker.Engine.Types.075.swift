import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageConfig: Hashable, Sendable, JSON.Coded {
        @Named("User")
        public var user: String?
        @Named("ExposedPorts")
        public var exposedPorts: [String: JSON]?
        @Named("Env")
        public var env: [String]?
        @Named("Cmd")
        public var cmd: [String]?
        @Named("Healthcheck")
        public var healthcheck: Docker.Engine.HealthConfig?
        @Named("ArgsEscaped")
        public var argsEscaped: Bool?
        @Named("Volumes")
        public var volumes: [String: JSON]?
        @Named("WorkingDir")
        public var workingDir: String?
        @Named("Entrypoint")
        public var entrypoint: [String]?
        @Named("OnBuild")
        public var onBuild: [String]?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("StopSignal")
        public var stopSignal: String?
        @Named("Shell")
        public var shell: [String]?

        public init(
            user: String? = nil,
            exposedPorts: [String: JSON]? = nil,
            env: [String]? = nil,
            cmd: [String]? = nil,
            healthcheck: Docker.Engine.HealthConfig? = nil,
            argsEscaped: Bool? = nil,
            volumes: [String: JSON]? = nil,
            workingDir: String? = nil,
            entrypoint: [String]? = nil,
            onBuild: [String]? = nil,
            labels: [String: String]? = nil,
            stopSignal: String? = nil,
            shell: [String]? = nil
        ) {
            self.user = user
            self.exposedPorts = exposedPorts
            self.env = env
            self.cmd = cmd
            self.healthcheck = healthcheck
            self.argsEscaped = argsEscaped
            self.volumes = volumes
            self.workingDir = workingDir
            self.entrypoint = entrypoint
            self.onBuild = onBuild
            self.labels = labels
            self.stopSignal = stopSignal
            self.shell = shell
        }
    }
}
