#if Release
    public import Docker
    public import Release_Server

    extension Release.Server.Registry {
        public static func docker(_ docker: Docker.API, server: Release.Server, package: Path::Path) -> Self {
            Self(
                kept: { input in
                    docker.images(of: server.image, label: "\(label)=\(input.commit)").lazy
                        .compactMap(OCI.Distribution.Reference.init(rawValue:))
                        .first
                },
                build: { input throws(Release.Server.Cause) in
                    do throws(Docker.Failure) {
                        try docker.build(
                            input.tag,
                            platform: server.platform,
                            contexts: ["binary": ".build/image"],
                            labels: [label: "\(input.commit)"],
                            in: package
                        )
                    } catch {
                        throw Release.Server.Cause(error.description)
                    }
                },
                push: { input throws(Release.Server.Cause) in
                    do throws(Docker.Failure) { try docker.push(input.tag) } catch { throw Release.Server.Cause(error.description) }
                    let unnamed = "Docker names no digest for \(input.tag) after its push"
                    let digests: [OCI.Distribution.Reference]
                    do throws(Docker.Failure) {
                        digests = try docker.digests(of: "\(input.tag)")
                    } catch {
                        throw Release.Server.Cause("\(unnamed):\n\(error.description)")
                    }
                    guard let named = digests.first else { throw Release.Server.Cause(unnamed) }
                    return named
                },
                prune: { input in
                    let images = docker.images(of: server.image, label: nil)
                        .filter { !$0.hasSuffix(":\(previous)") && !$0.hasSuffix(":\(current)") }
                    for (index, old) in images.enumerated() where Cardinal(Swift.UInt(index)) >= input.count { docker.untag(old) }
                },
                settle: { input throws(Release.Server.Cause) in
                    let marks = [(input.previous, previous), (input.image, current)]
                    for (image, mark) in marks {
                        guard let image else { continue }
                        do throws(Docker.Failure) {
                            try docker.tag(image, as: named(mark, of: server.image))
                        } catch {
                            throw Release.Server.Cause(error.description)
                        }
                    }
                },
                healthy: { _ in
                    [current, previous].compactMap { mark in
                        do throws(Docker.Failure) {
                            return try docker.digests(of: named(mark, of: server.image)).first
                        } catch {
                            return nil
                        }
                    }
                }
            )
        }

        static let label = "release.commit"

        static let previous = "previous"

        static let current = "current"

        static func named(_ tag: Swift.String, of image: OCI.Distribution.Reference) -> Swift.String {
            do {
                return "\(OCI.Distribution.Reference(registry: image.registry, name: image.name, tag: try OCI.Distribution.Tag(tag)))"
            } catch {
                return tag
            }
        }
    }
#endif
