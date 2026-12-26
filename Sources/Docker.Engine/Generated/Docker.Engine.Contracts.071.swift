public import Docker_Engine_Types

extension Docker.Engine.Path.Containers {
    public struct Item: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Containers {
    public func callAsFunction(_ id: String) -> Docker.Engine.Path.Containers.Item { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Containers.Item {
    public func resize(h: Int64, w: Int64) async throws(Docker.Engine.Failure) {
        try await self.contract.containers.resize(id: self.id, DockerEngineContracts.API.Containers.Request.ResizeQuery(h: h, w: w))
    }

    public func start(detachKeys: String? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.containers.start(id: self.id, DockerEngineContracts.API.Containers.Request.StartQuery(detachKeys: detachKeys))
    }

    public func stop(signal: String? = nil, t: Int64? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.containers.stop(id: self.id, DockerEngineContracts.API.Containers.Request.StopQuery(signal: signal, t: t))
    }

    public func restart(signal: String? = nil, t: Int64? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.containers.restart(id: self.id, DockerEngineContracts.API.Containers.Request.RestartQuery(signal: signal, t: t))
    }

    public func kill(signal: String? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.containers.kill(id: self.id, DockerEngineContracts.API.Containers.Request.KillQuery(signal: signal))
    }

    public func update(
        cpuShares: Int64? = nil,
        memory: Int64? = nil,
        cgroupParent: String? = nil,
        blkioWeight: Int64? = nil,
        blkioWeightDevice: [DockerEngineContracts.API.Containers.Request.Update.BlkioWeightDevice]? = nil,
        blkioDeviceReadBps: [Docker.Engine.ThrottleDevice]? = nil,
        blkioDeviceWriteBps: [Docker.Engine.ThrottleDevice]? = nil,
        blkioDeviceReadIOps: [Docker.Engine.ThrottleDevice]? = nil,
        blkioDeviceWriteIOps: [Docker.Engine.ThrottleDevice]? = nil,
        cpuPeriod: Int64? = nil,
        cpuQuota: Int64? = nil,
        cpuRealtimePeriod: Int64? = nil,
        cpuRealtimeRuntime: Int64? = nil,
        cpusetCpus: String? = nil,
        cpusetMems: String? = nil,
        devices: [Docker.Engine.DeviceMapping]? = nil,
        deviceCgroupRules: [String]? = nil,
        deviceRequests: [Docker.Engine.DeviceRequest]? = nil,
        memoryReservation: Int64? = nil,
        memorySwap: Int64? = nil,
        memorySwappiness: Int64? = nil,
        nanoCpus: Int64? = nil,
        oomKillDisable: Bool? = nil,
        init: Bool? = nil,
        pidsLimit: Int64? = nil,
        ulimits: [DockerEngineContracts.API.Containers.Request.Update.Ulimits]? = nil,
        cpuCount: Int64? = nil,
        cpuPercent: Int64? = nil,
        iOMaximumIOps: Int64? = nil,
        iOMaximumBandwidth: Int64? = nil,
        restartPolicy: Docker.Engine.RestartPolicy? = nil
    ) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerUpdateResponse {
        try await self.contract.containers.update(
            id: self.id,
            DockerEngineContracts.API.Containers.Request.Update(
                cpuShares: cpuShares,
                memory: memory,
                cgroupParent: cgroupParent,
                blkioWeight: blkioWeight,
                blkioWeightDevice: blkioWeightDevice,
                blkioDeviceReadBps: blkioDeviceReadBps,
                blkioDeviceWriteBps: blkioDeviceWriteBps,
                blkioDeviceReadIOps: blkioDeviceReadIOps,
                blkioDeviceWriteIOps: blkioDeviceWriteIOps,
                cpuPeriod: cpuPeriod,
                cpuQuota: cpuQuota,
                cpuRealtimePeriod: cpuRealtimePeriod,
                cpuRealtimeRuntime: cpuRealtimeRuntime,
                cpusetCpus: cpusetCpus,
                cpusetMems: cpusetMems,
                devices: devices,
                deviceCgroupRules: deviceCgroupRules,
                deviceRequests: deviceRequests,
                memoryReservation: memoryReservation,
                memorySwap: memorySwap,
                memorySwappiness: memorySwappiness,
                nanoCpus: nanoCpus,
                oomKillDisable: oomKillDisable,
                init: `init`,
                pidsLimit: pidsLimit,
                ulimits: ulimits,
                cpuCount: cpuCount,
                cpuPercent: cpuPercent,
                iOMaximumIOps: iOMaximumIOps,
                iOMaximumBandwidth: iOMaximumBandwidth,
                restartPolicy: restartPolicy
            )
        )
    }

    public func rename(name: String) async throws(Docker.Engine.Failure) {
        try await self.contract.containers.rename(id: self.id, DockerEngineContracts.API.Containers.Request.RenameQuery(name: name))
    }

    public func pause() async throws(Docker.Engine.Failure) { try await self.contract.containers.pause(id: self.id) }

    public func unpause() async throws(Docker.Engine.Failure) { try await self.contract.containers.unpause(id: self.id) }

    public func wait(condition: DockerEngineContracts.API.Containers.Request.WaitQuery.Condition? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerWaitResponse {
        try await self.contract.containers.wait(id: self.id, DockerEngineContracts.API.Containers.Request.WaitQuery(condition: condition))
    }

    public func delete(v: Bool? = nil, force: Bool? = nil, link: Bool? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.containers.delete(id: self.id, DockerEngineContracts.API.Containers.Request.DeleteQuery(v: v, force: force, link: link))
    }

    public func exec(
        attachStdin: Bool? = nil,
        attachStdout: Bool? = nil,
        attachStderr: Bool? = nil,
        consoleSize: [Int64]? = nil,
        detachKeys: String? = nil,
        tty: Bool? = nil,
        env: [String]? = nil,
        cmd: [String]? = nil,
        privileged: Bool? = nil,
        user: String? = nil,
        workingDir: String? = nil
    ) async throws(Docker.Engine.Failure) -> Docker.Engine.IDResponse {
        try await self.contract.containers.exec(
            id: self.id,
            DockerEngineContracts.API.Containers.Request.Exec(
                attachStdin: attachStdin,
                attachStdout: attachStdout,
                attachStderr: attachStderr,
                consoleSize: consoleSize,
                detachKeys: detachKeys,
                tty: tty,
                env: env,
                cmd: cmd,
                privileged: privileged,
                user: user,
                workingDir: workingDir
            )
        )
    }
}
