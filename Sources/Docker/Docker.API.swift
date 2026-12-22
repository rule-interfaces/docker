public import Cardinal
public import IETF_RFC_3986
public import Interface
public import OCI_Distribution
public import OCI_Image
public import Path
public import Process
public import Process_Interface
internal import Standard_Library_Extensions

extension Docker {
    @Interface(inputConformances: ["Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            func network(_ name: Swift.String) throws(Docker.Failure)

            func start(_ container: Docker.Container) throws(Docker.Failure)

            func execute(_ arguments: [Swift.String], in container: Swift.String) throws(Docker.Failure) -> Swift.String

            func run(
                _ program: Swift.String,
                _ arguments: [Swift.String],
                in image: OCI.Distribution.Reference,
                platform: OCI.Image.Platform
            ) throws(Docker.Failure) -> Swift.String

            func address(of container: Swift.String, port: IETF.RFC.`3986`.URI.Port) -> IETF.RFC.`3986`.URI.Authority?

            func running(_ container: Swift.String) -> Swift.Bool

            func log(of container: Swift.String, lines: Cardinal) -> Swift.String

            func remove(_ containers: [Swift.String], network: Swift.String)

            func images(of repository: OCI.Distribution.Reference, label: Swift.String?) -> [Swift.String]

            func build(
                _ tag: OCI.Distribution.Reference,
                platform: OCI.Image.Platform,
                contexts: [Swift.String: Swift.String],
                labels: [Swift.String: Swift.String],
                in folder: Path::Path
            ) throws(Docker.Failure)

            func push(_ tag: OCI.Distribution.Reference) throws(Docker.Failure)

            func digests(of image: Swift.String) throws(Docker.Failure) -> [OCI.Distribution.Reference]

            func tag(_ image: OCI.Distribution.Reference, as name: Swift.String) throws(Docker.Failure)

            func untag(_ name: Swift.String)
        }
    }
}

extension Docker.API {
    public static func process(_ program: Process.Program) -> Self {
        let done = { @Sendable (arguments: [Swift.String], folder: Path::Path?) throws(Docker.Failure) -> Process.Output in
            let ran = program.run(["docker"] + arguments, in: folder)
            guard ran.succeeded else { throw Docker.Failure(ran) }
            return ran
        }
        return Self(
            network: { input throws(Docker.Failure) in
                _ = try done(["network", "create", input.name], nil)
            },
            start: { input throws(Docker.Failure) in
                let container = input.container
                var arguments = ["run", "--detach", "--name", container.name, "--network", container.network]
                if let platform = container.platform { arguments += ["--platform", "\(platform)"] }
                if let port = container.port { arguments += ["--publish", "127.0.0.1::\(port.value)"] }
                for (name, value) in container.environment.sorted(by: { $0.key < $1.key }) { arguments += ["--env", "\(name)=\(value)"] }
                _ = try done(arguments + ["\(container.image)"], nil)
            },
            execute: { input throws(Docker.Failure) in
                try done(["exec", input.container] + input.arguments, nil).output
            },
            run: { input throws(Docker.Failure) in
                try done(
                    ["run", "--rm", "--network", "none", "--platform", "\(input.platform)", "--entrypoint", input.program, "\(input.image)"] + input.arguments,
                    nil
                ).output
            },
            address: { input in
                let published = program.run(["docker", "port", input.container, "\(input.port.value)/tcp"])
                guard published.succeeded else { return nil }
                guard let line = published.output.split(separator: "\n").first else { return nil }
                do {
                    return try IETF.RFC.`3986`.URI.Authority(Swift.String(line.trimming(where: \.isWhitespace)))
                } catch {
                    return nil
                }
            },
            running: { input in
                program.run(["docker", "inspect", "--format", "{{.State.Running}}", input.container]).output.trimming(where: \.isWhitespace) == "true"
            },
            log: { input in
                program.run(["docker", "logs", "--tail", "\(input.lines)", input.container]).said
            },
            remove: { input in
                _ = program.run(["docker", "rm", "--force", "--volumes"] + input.containers)
                _ = program.run(["docker", "network", "rm", input.network])
            },
            images: { input in
                let filter = input.label.map { ["--filter", "label=\($0)"] } ?? []
                return program.run(["docker", "images"] + filter + ["--format", "{{.Repository}}:{{.Tag}}", "\(input.repository)"])
                    .output.split(separator: "\n")
                    .map { Swift.String($0.trimming(where: \.isWhitespace)) }
            },
            build: { input throws(Docker.Failure) in
                var arguments = ["build", "--quiet", "--platform", "\(input.platform)"]
                for (name, path) in input.contexts.sorted(by: { $0.key < $1.key }) { arguments += ["--build-context", "\(name)=\(path)"] }
                for (name, value) in input.labels.sorted(by: { $0.key < $1.key }) { arguments += ["--label", "\(name)=\(value)"] }
                _ = try done(arguments + ["-t", "\(input.tag)", "."], input.folder)
            },
            push: { input throws(Docker.Failure) in
                _ = try done(["push", "--quiet", "\(input.tag)"], nil)
            },
            digests: { input throws(Docker.Failure) in
                try done(["inspect", "--format", "{{range .RepoDigests}}{{println .}}{{end}}", input.image], nil)
                    .output.split(separator: "\n")
                    .map { Swift.String($0.trimming(where: \.isWhitespace)) }
                    .compactMap(OCI.Distribution.Reference.init(rawValue:))
                    .filter { $0.digest != nil }
            },
            tag: { input throws(Docker.Failure) in
                _ = try done(["tag", "\(input.image)", input.name], nil)
            },
            untag: { input in
                _ = program.run(["docker", "rmi", input.name])
            }
        )
    }
}
