import Coder_Macros
public import Docker_Engine_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DockerEngineContracts.API.Containers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: DockerEngineContracts.API.Containers.Create.Request.CreateQuery,
                _ request: DockerEngineContracts.API.Containers.Create.Request.Create
            ) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerCreateResponse
        }
    }
}

extension DockerEngineContracts.API.Containers.Create: HTTP.Interface {}

extension DockerEngineContracts.API.Containers.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/containers/create"
        HTTP.Query.form(DockerEngineContracts.API.Containers.Create.Request.CreateQuery.self)
        HTTP.Body.json(DockerEngineContracts.API.Containers.Create.Request.Create.self)
    }
}

extension DockerEngineContracts.API.Containers.Create {
    public enum Request {}
}

extension DockerEngineContracts.API.Containers.Create.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var platform: String?

        public init(name: String? = nil, platform: String? = nil) {
            self.name = name
            self.platform = platform
        }
    }
}

extension DockerEngineContracts.API.Containers.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        @Named("HostConfig")
        public var hostConfig: Docker.Engine.HostConfig?
        @Named("NetworkingConfig")
        public var networkingConfig: Docker.Engine.NetworkingConfig?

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
            shell: [String]? = nil,
            hostConfig: Docker.Engine.HostConfig? = nil,
            networkingConfig: Docker.Engine.NetworkingConfig? = nil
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
            self.hostConfig = hostConfig
            self.networkingConfig = networkingConfig
        }
    }
}
