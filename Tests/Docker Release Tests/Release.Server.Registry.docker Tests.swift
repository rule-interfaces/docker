#if Release
    import Docker
    import Docker_Release
    import Release_Server
    import Synchronization
    import Testing

    @Suite
    struct `Release.Server.Registry.docker Tests` {
        static let digest = "ghcr.io/owner/product@sha256:" + Swift.String(repeating: "ab", count: 32)

        static let commit = Swift.String(repeating: "c1", count: 20)

        final class Calls: Sendable {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let seen = Mutex<[Swift.String]>([])

            func registry(failing: Swift.String? = nil, saying text: Swift.String = "") throws -> Release.Server.Registry {
                let program = Process.Program(
                    running: .init { input throws(Process.Error) in
                        let line = input.configuration.arguments.dropFirst().joined(separator: " ")
                        self.seen.withLock { $0.append(line) }
                        let failed = failing.map { line.contains($0) } ?? false
                        return Process.Output(status: .exited(code: failed ? 1 : 0), stdout: Swift.Array((failed ? "" : text).utf8), stderr: [])
                    },
                    path: ["/usr/bin"]
                )
                return .docker(.process(program), server: try `Release.Server.Registry.docker Tests`.server(), package: "/r/server")
            }

            var lines: [Swift.String] { seen.withLock { $0 } }
        }

        static func server() throws -> Release.Server {
            Release.Server(
                product: "product",
                repository: try IETF.RFC.`3986`.URI("https://github.com/owner/product"),
                image: try OCI.Distribution.Reference("ghcr.io/owner/product"),
                health: try IETF.RFC.`3986`.URI("https://product.example/health"),
                toolchain: .init(
                    version: .init(major: 6, minor: 4, patch: 4),
                    sdk: try .init("swift-6.4.4-RELEASE_static-linux-0.1.0"),
                    bundle: try IETF.RFC.`3986`.URI("https://download.swift.org/static-sdk.artifactbundle.tar.gz"),
                    checksum: try #require(NIST.FIPS.`180`.Digest(hex: Swift.String(repeating: "00", count: 32))),
                    triple: try LLVM.Triple("x86_64-swift-linux-musl")
                ),
                platform: try .init("linux/amd64")
            )
        }

        @Test
        func `the image kept for a commit is the one Docker lists under its label`() throws {
            let calls = Calls()
            let commit = try Git.Object.ID(Self.commit)
            #expect(try calls.registry(saying: "ghcr.io/owner/product:a\n").kept(commit: commit) == (try OCI.Distribution.Reference("ghcr.io/owner/product:a")))
            #expect(calls.lines.first?.contains("--filter label=release.commit=\(Self.commit)") == true)
        }

        @Test
        func `an image is built with its commit and pushed under its digest`() throws {
            let calls = Calls()
            let tag = try OCI.Distribution.Reference("ghcr.io/owner/product:new")
            let registry = try calls.registry(saying: Self.digest)
            try registry.build(tag, commit: try Git.Object.ID(Self.commit))
            #expect(try registry.push(tag) == (try OCI.Distribution.Reference(Self.digest)))
            #expect(calls.lines.first?.hasPrefix("docker build --quiet --platform linux/amd64 --build-context binary=.build/image --label release.commit=") == true)
        }

        @Test
        func `a push without a digest says so`() throws {
            let tag = try OCI.Distribution.Reference("ghcr.io/owner/product:new")
            let unnamed = "Docker names no digest for ghcr.io/owner/product:new after its push"
            #expect(throws: Release.Server.Cause(unnamed)) { try Calls().registry().push(tag) }
            #expect(throws: Release.Server.Cause("\(unnamed):\nexit status 1")) { try Calls().registry(failing: "inspect").push(tag) }
            #expect(throws: Release.Server.Cause("exit status 1")) { try Calls().registry(failing: "push").push(tag) }
            #expect(throws: Release.Server.Cause("exit status 1")) {
                try Calls().registry(failing: "build").build(tag, commit: try Git.Object.ID(`Release.Server.Registry.docker Tests`.commit))
            }
        }

        @Test
        func `pruning keeps the newest images and the marked ones`() throws {
            let calls = Calls()
            try calls.registry(saying: "product:previous\nproduct:current\nproduct:b\nproduct:a\n").prune(keeping: 1)
            #expect(calls.lines.filter { $0.hasPrefix("docker rmi") } == ["docker rmi product:a"])
        }

        @Test
        func `a healthy image is marked, and the marked ones are the healthy ones`() throws {
            let calls = Calls()
            let registry = try calls.registry(saying: Self.digest)
            let image = try OCI.Distribution.Reference(Self.digest)
            try registry.settle(previous: nil, healthy: image)
            #expect(calls.lines == ["docker tag \(Self.digest) ghcr.io/owner/product:current"])
            #expect(registry.healthy() == [image, image])
            #expect(try Calls().registry(failing: "inspect").healthy().isEmpty)
            #expect(throws: Release.Server.Cause("exit status 1")) { try Calls().registry(failing: "tag").settle(previous: image, healthy: image) }
        }
    }
#endif
