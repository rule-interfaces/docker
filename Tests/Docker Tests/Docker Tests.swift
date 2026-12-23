import Docker
import Synchronization
import Testing

@Suite
struct `Docker Tests` {
    final class Calls: Sendable {
        // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
        let seen = Mutex<[Process.Spawn.Configuration]>([])

        func docker(_ code: Swift.Int32 = 0, saying text: Swift.String = "") -> Docker.API {
            .process(
                Process.Program(
                    running: .init { input throws(Process.Error) in
                        self.seen.withLock { $0.append(input.configuration) }
                        return Process.Output(status: .exited(code: code), stdout: Swift.Array(text.utf8), stderr: [])
                    },
                    path: ["/usr/bin"]
                )
            )
        }

        var lines: [Swift.String] { seen.withLock { $0.map { $0.arguments.dropFirst().joined(separator: " ") } } }

        var folders: [Path::Path?] { seen.withLock { $0.map(\.directory) } }
    }

    static func image(_ text: Swift.String = "ghcr.io/owner/product:new") throws -> OCI.Distribution.Reference {
        try OCI.Distribution.Reference(text)
    }

    static let digest = "ghcr.io/owner/product@sha256:" + Swift.String(repeating: "ab", count: 32)

    @Test
    func `a container starts on its network with its port and environment`() throws {
        let calls = Calls()
        try calls.docker().start(
            .init(
                name: "database",
                image: try Self.image("postgres:18"),
                network: "check",
                platform: try .init("linux/amd64"),
                environment: [try .init("B"): "2", try .init("A"): "1"],
                port: 5432
            )
        )
        #expect(calls.lines == ["docker run --detach --name database --network check --platform linux/amd64 --publish 127.0.0.1::5432 --env A=1 --env B=2 postgres:18"])
    }

    @Test
    func `an image prints in a container of its own, by its program alone, without a network`() throws {
        let calls = Calls()
        let text = try calls.docker(saying: "# Terms\n").run("product", ["legal", "terms.md"], in: try Self.image(), platform: try .init("linux/amd64"))
        #expect(text == "# Terms\n")
        #expect(calls.lines == ["docker run --rm --network none --platform linux/amd64 --entrypoint product ghcr.io/owner/product:new legal terms.md"])
    }

    @Test
    func `a network is created, a command runs in a container and both are removed`() throws {
        let calls = Calls()
        let docker = calls.docker(saying: "done")
        try docker.network("check")
        #expect(try docker.execute(["pg_isready"], in: "database") == "done")
        docker.remove(["database", "server"], network: "check")
        #expect(
            calls.lines == [
                "docker network create check", "docker exec database pg_isready", "docker rm --force --volumes database server", "docker network rm check",
            ]
        )
    }

    @Test
    func `a container is asked for its address, its state and its log`() {
        let calls = Calls()
        #expect(calls.docker(saying: "127.0.0.1:49153\n").address(of: "database", port: 5432) != nil)
        #expect(calls.docker(1).address(of: "database", port: 5432) == nil)
        #expect(calls.docker(saying: "true\n").running("database"))
        #expect(calls.docker(saying: "false\n").running("database") == false)
        #expect(calls.docker(saying: "ready").log(of: "database", lines: 20) == "ready")
        #expect(calls.lines.last == "docker logs --tail 20 database")
    }

    @Test
    func `images are listed by repository and label, tagged and untagged`() throws {
        let calls = Calls()
        let docker = calls.docker(saying: "product:a\nproduct:b\n")
        #expect(docker.images(of: try Self.image(), label: "release.tree=c1") == ["product:a", "product:b"])
        try docker.tag(try Self.image(), as: "product:current")
        docker.untag("product:a")
        #expect(
            calls.lines == [
                "docker images --filter label=release.tree=c1 --format {{.Repository}}:{{.Tag}} ghcr.io/owner/product:new",
                "docker tag ghcr.io/owner/product:new product:current",
                "docker rmi product:a",
            ]
        )
    }

    @Test
    func `an image is built in its folder with its contexts and labels in order, pushed and named by its digest`() throws {
        let calls = Calls()
        let docker = calls.docker(saying: "\(Self.digest)\nproduct:new\n")
        try docker.build(
            try Self.image(),
            platform: try .init("linux/amd64"),
            contexts: ["binary": ".build/image", "assets": "public"],
            labels: ["release.tree": "c1", "release.commit": "d2"],
            in: "/r/server"
        )
        try docker.push(try Self.image())
        #expect(try docker.digests(of: "ghcr.io/owner/product:new") == [try Self.image(Self.digest)])
        #expect(
            calls.lines.first
                == "docker build --quiet --platform linux/amd64 --build-context assets=public --build-context binary=.build/image --label release.commit=d2 --label release.tree=c1 -t ghcr.io/owner/product:new ."
        )
        #expect(calls.folders == ["/r/server", nil, nil])
    }

    @Test
    func `a refused command throws what was said and its exit`() {
        let refused = Calls().docker(1, saying: "no daemon")
        #expect(throws: Docker.Failure("no daemon\nexit status 1")) { try refused.network("check") }
        #expect(throws: Docker.Failure("no daemon\nexit status 1")) { try refused.digests(of: "product:new") }
    }
}
