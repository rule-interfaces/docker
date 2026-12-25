public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Docker.Engine.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Build: Build.Interface, Sendable {
        public protocol Interface {
            var prune: Docker.Engine.API.Build.Prune { get }
            func create(_ query: Docker.Engine.API.Build.Request.CreateQuery, _ headers: Docker.Engine.API.Build.Request.CreateHeaders, _ request: [Byte]) async throws(Docker.Engine.Failure)
        }
    }
}

extension Docker.Engine.API.Build: HTTP.Interface {}

extension Docker.Engine.API.Build.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/build"
        HTTP.Query.form(Docker.Engine.API.Build.Request.CreateQuery.self)
        HTTP.Header.record(Docker.Engine.API.Build.Request.CreateHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension Docker.Engine.API.Build {
    public enum Request {}
}

extension Docker.Engine.API.Build.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var dockerfile: String?
        public var t: String?
        public var extrahosts: String?
        public var remote: String?
        public var q: Bool?
        public var nocache: Bool?
        public var cachefrom: String?
        public var pull: String?
        public var rm: Bool?
        public var forcerm: Bool?
        public var memory: Int64?
        public var memswap: Int64?
        public var cpushares: Int64?
        public var cpusetcpus: String?
        public var cpuperiod: Int64?
        public var cpuquota: Int64?
        public var buildargs: String?
        public var shmsize: Int64?
        public var squash: Bool?
        public var labels: String?
        public var networkmode: String?
        public var platform: String?
        public var target: String?
        public var outputs: String?
        public var version: Docker.Engine.API.Build.Request.CreateQuery.Version?

        public init(
            dockerfile: String? = nil,
            t: String? = nil,
            extrahosts: String? = nil,
            remote: String? = nil,
            q: Bool? = nil,
            nocache: Bool? = nil,
            cachefrom: String? = nil,
            pull: String? = nil,
            rm: Bool? = nil,
            forcerm: Bool? = nil,
            memory: Int64? = nil,
            memswap: Int64? = nil,
            cpushares: Int64? = nil,
            cpusetcpus: String? = nil,
            cpuperiod: Int64? = nil,
            cpuquota: Int64? = nil,
            buildargs: String? = nil,
            shmsize: Int64? = nil,
            squash: Bool? = nil,
            labels: String? = nil,
            networkmode: String? = nil,
            platform: String? = nil,
            target: String? = nil,
            outputs: String? = nil,
            version: Docker.Engine.API.Build.Request.CreateQuery.Version? = nil
        ) {
            self.dockerfile = dockerfile
            self.t = t
            self.extrahosts = extrahosts
            self.remote = remote
            self.q = q
            self.nocache = nocache
            self.cachefrom = cachefrom
            self.pull = pull
            self.rm = rm
            self.forcerm = forcerm
            self.memory = memory
            self.memswap = memswap
            self.cpushares = cpushares
            self.cpusetcpus = cpusetcpus
            self.cpuperiod = cpuperiod
            self.cpuquota = cpuquota
            self.buildargs = buildargs
            self.shmsize = shmsize
            self.squash = squash
            self.labels = labels
            self.networkmode = networkmode
            self.platform = platform
            self.target = target
            self.outputs = outputs
            self.version = version
        }
    }
}

extension Docker.Engine.API.Build.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRegistryConfig: String?

        public init(xRegistryConfig: String? = nil) {
            self.xRegistryConfig = xRegistryConfig
        }

        public static var names: [String] { ["X-Registry-Config"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(xRegistryConfig: values.xRegistryConfig)
        }

        public var values: Values { .init(xRegistryConfig: xRegistryConfig) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("X-Registry-Config")
            public var xRegistryConfig: String?

            public init(xRegistryConfig: String? = nil) {
                self.xRegistryConfig = xRegistryConfig
            }
        }
    }
}

extension Docker.Engine.API.Build.Request.CreateQuery {
    public enum Version: String, Hashable, Sendable, Form.Coded {
        case _1 = "1"
        case _2 = "2"
    }
}
