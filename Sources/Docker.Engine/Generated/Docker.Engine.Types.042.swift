import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Node: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var iD: String?
        @Named("Version")
        public var version: Docker.Engine.ObjectVersion?
        @Named("CreatedAt")
        public var createdAt: String?
        @Named("UpdatedAt")
        public var updatedAt: String?
        @Named("Spec")
        public var spec: Docker.Engine.NodeSpec?
        @Named("Description")
        public var description: Docker.Engine.NodeDescription?
        @Named("Status")
        public var status: Docker.Engine.NodeStatus?
        @Named("ManagerStatus")
        public var managerStatus: Docker.Engine.ManagerStatus?

        public init(
            iD: String? = nil,
            version: Docker.Engine.ObjectVersion? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            spec: Docker.Engine.NodeSpec? = nil,
            description: Docker.Engine.NodeDescription? = nil,
            status: Docker.Engine.NodeStatus? = nil,
            managerStatus: Docker.Engine.ManagerStatus? = nil
        ) {
            self.iD = iD
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.spec = spec
            self.description = description
            self.status = status
            self.managerStatus = managerStatus
        }
    }
}
