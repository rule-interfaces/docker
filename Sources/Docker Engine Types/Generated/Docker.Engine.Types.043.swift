import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwarmSpec: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("Orchestration")
        public var orchestration: Docker.Engine.SwarmSpec.Orchestration?
        @Named("Raft")
        public var raft: Docker.Engine.SwarmSpec.Raft?
        @Named("Dispatcher")
        public var dispatcher: Docker.Engine.SwarmSpec.Dispatcher?
        @Named("CAConfig")
        public var caConfig: Docker.Engine.SwarmSpec.CAConfig?
        @Named("EncryptionConfig")
        public var encryptionConfig: Docker.Engine.SwarmSpec.EncryptionConfig?
        @Named("TaskDefaults")
        public var taskDefaults: Docker.Engine.SwarmSpec.TaskDefaults?

        public init(
            name: String? = nil,
            labels: [String: String]? = nil,
            orchestration: Docker.Engine.SwarmSpec.Orchestration? = nil,
            raft: Docker.Engine.SwarmSpec.Raft? = nil,
            dispatcher: Docker.Engine.SwarmSpec.Dispatcher? = nil,
            caConfig: Docker.Engine.SwarmSpec.CAConfig? = nil,
            encryptionConfig: Docker.Engine.SwarmSpec.EncryptionConfig? = nil,
            taskDefaults: Docker.Engine.SwarmSpec.TaskDefaults? = nil
        ) {
            self.name = name
            self.labels = labels
            self.orchestration = orchestration
            self.raft = raft
            self.dispatcher = dispatcher
            self.caConfig = caConfig
            self.encryptionConfig = encryptionConfig
            self.taskDefaults = taskDefaults
        }
    }
}

extension Docker.Engine.SwarmSpec.CAConfig.ExternalCAs.ProtocolValue {
    public var description: String { rawValue }
}

extension Docker.Engine.SwarmSpec.CAConfig.ExternalCAs {
    public enum ProtocolValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cfssl
    }
}

extension Docker.Engine.SwarmSpec.CAConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalCAs: Hashable, Sendable, JSON.Coded {
        @Named("Protocol")
        @Absent(Docker.Engine.SwarmSpec.CAConfig.ExternalCAs.ProtocolValue.cfssl)
        public let `protocol`: Docker.Engine.SwarmSpec.CAConfig.ExternalCAs.ProtocolValue
        @Named("URL")
        public var url: String?
        @Named("Options")
        public var options: [String: String]?
        @Named("CACert")
        public var caCert: String?

        public init(url: String? = nil, options: [String: String]? = nil, caCert: String? = nil) {
            self.url = url
            self.options = options
            self.caCert = caCert
            self.`protocol` = .cfssl
        }

        private init(protocol: Docker.Engine.SwarmSpec.CAConfig.ExternalCAs.ProtocolValue, url: String?, options: [String: String]?, caCert: String?) {
            self.`protocol` = `protocol`
            self.url = url
            self.options = options
            self.caCert = caCert
        }
    }
}

extension Docker.Engine.SwarmSpec.TaskDefaults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogDriver: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Options")
        public var options: [String: String]?

        public init(name: String? = nil, options: [String: String]? = nil) {
            self.name = name
            self.options = options
        }
    }
}

extension Docker.Engine.SwarmSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Orchestration: Hashable, Sendable, JSON.Coded {
        @Named("TaskHistoryRetentionLimit")
        public var taskHistoryRetentionLimit: Int64?

        public init(taskHistoryRetentionLimit: Int64? = nil) {
            self.taskHistoryRetentionLimit = taskHistoryRetentionLimit
        }
    }
}

extension Docker.Engine.SwarmSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Raft: Hashable, Sendable, JSON.Coded {
        @Named("SnapshotInterval")
        public var snapshotInterval: UInt64?
        @Named("KeepOldSnapshots")
        public var keepOldSnapshots: UInt64?
        @Named("LogEntriesForSlowFollowers")
        public var logEntriesForSlowFollowers: UInt64?
        @Named("ElectionTick")
        public var electionTick: Int64?
        @Named("HeartbeatTick")
        public var heartbeatTick: Int64?

        public init(snapshotInterval: UInt64? = nil, keepOldSnapshots: UInt64? = nil, logEntriesForSlowFollowers: UInt64? = nil, electionTick: Int64? = nil, heartbeatTick: Int64? = nil) {
            self.snapshotInterval = snapshotInterval
            self.keepOldSnapshots = keepOldSnapshots
            self.logEntriesForSlowFollowers = logEntriesForSlowFollowers
            self.electionTick = electionTick
            self.heartbeatTick = heartbeatTick
        }
    }
}

extension Docker.Engine.SwarmSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dispatcher: Hashable, Sendable, JSON.Coded {
        @Named("HeartbeatPeriod")
        public var heartbeatPeriod: Int64?

        public init(heartbeatPeriod: Int64? = nil) {
            self.heartbeatPeriod = heartbeatPeriod
        }
    }
}

extension Docker.Engine.SwarmSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CAConfig: Hashable, Sendable, JSON.Coded {
        @Named("NodeCertExpiry")
        public var nodeCertExpiry: Int64?
        @Named("ExternalCAs")
        public var externalCas: [Docker.Engine.SwarmSpec.CAConfig.ExternalCAs]?
        @Named("SigningCACert")
        public var signingCaCert: String?
        @Named("SigningCAKey")
        public var signingCaKey: String?
        @Named("ForceRotate")
        public var forceRotate: UInt64?

        public init(
            nodeCertExpiry: Int64? = nil,
            externalCas: [Docker.Engine.SwarmSpec.CAConfig.ExternalCAs]? = nil,
            signingCaCert: String? = nil,
            signingCaKey: String? = nil,
            forceRotate: UInt64? = nil
        ) {
            self.nodeCertExpiry = nodeCertExpiry
            self.externalCas = externalCas
            self.signingCaCert = signingCaCert
            self.signingCaKey = signingCaKey
            self.forceRotate = forceRotate
        }
    }
}

extension Docker.Engine.SwarmSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EncryptionConfig: Hashable, Sendable, JSON.Coded {
        @Named("AutoLockManagers")
        public var autoLockManagers: Bool?

        public init(autoLockManagers: Bool? = nil) {
            self.autoLockManagers = autoLockManagers
        }
    }
}

extension Docker.Engine.SwarmSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskDefaults: Hashable, Sendable, JSON.Coded {
        @Named("LogDriver")
        public var logDriver: Docker.Engine.SwarmSpec.TaskDefaults.LogDriver?

        public init(logDriver: Docker.Engine.SwarmSpec.TaskDefaults.LogDriver? = nil) {
            self.logDriver = logDriver
        }
    }
}
